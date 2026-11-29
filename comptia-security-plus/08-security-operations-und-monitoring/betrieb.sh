#!/usr/bin/env bash
# Modul 8: Security Operations. Echt: Logparser, Korrelation, tcpdump auf lo, Alarm-Triage nach Punkten. Erfundene Protokolle.
. "$(dirname "$0")/../lab.sh"
lab_up
cat > auth.log <<'L'
2026-11-29T08:01:01 srv1 sshd Failed password for anna from 203.0.113.7
2026-11-29T08:01:03 srv1 sshd Failed password for ben from 203.0.113.7
2026-11-29T08:01:05 srv1 sshd Failed password for cem from 203.0.113.7
2026-11-29T08:01:09 srv1 sshd Accepted password for cem from 203.0.113.7
2026-11-29T08:30:00 srv2 sshd Accepted publickey for anna from 192.0.2.10
L
step "1. Security Monitoring: Logquellen vereinheitlichen (echte Normalisierung einer Logdatei)"
python3 - <<'PY'
import re, json
for z in open('auth.log'):
    m = re.match(r'(\S+) (\S+) sshd (Failed|Accepted) (\w+) for (\w+) from (\S+)', z)
    print(json.dumps(dict(zeit=m[1], host=m[2], ergebnis='fehlgeschlagen' if m[3] == 'Failed' else 'erfolgreich', benutzer=m[5], quelle=m[6]), ensure_ascii=False))
PY
step "2. SIEM-Korrelation: viele Fehlversuche, danach Erfolg derselben Quelle (echte Regel auf dem Log)"
python3 - <<'PY'
import re, collections
f = collections.defaultdict(int)
for z in open('auth.log'):
    m = re.search(r'(Failed|Accepted) password for (\w+) from (\S+)', z)
    if not m: continue
    if m[1] == 'Failed': f[m[3]] += 1
    elif f[m[3]] >= 3: print('ALARM: Erfolg für %s von %s nach %d Fehlversuchen (Verdacht Spraying mit Treffer)' % (m[2], m[3], f[m[3]]))
PY
step "3. SOAR und Playbooks: wiederholbarer Ablauf als Funktion mit Genehmigungsschritt (Modell)"
python3 - <<'PY'
def playbook(alarm):
    s = ['Alarm anreichern (Reputation der Quelle abfragen)', 'Ticket anlegen']
    if alarm['schwere'] >= 3: s += ['Quelle blockieren (Genehmigung durch Analyst nötig)', 'Konto zurücksetzen lassen']
    return s
for a in [dict(name='Spraying mit Treffer', schwere=4), dict(name='Port-Scan intern', schwere=1)]:
    print(a['name'] + ':'); [print('   %d. %s' % (i, x)) for i, x in enumerate(playbook(a), 1)]
PY
step "4. Alert Triage: Priorität aus Schwere, Kritikalität und Vertrauen berechnen"
python3 - <<'PY'
al = [('Spraying mit Treffer', 4, 3, 0.9), ('Virenfund Testrechner', 3, 1, 0.8), ('Ungewöhnliche Uhrzeit Anmeldung', 2, 2, 0.3)]
for n, s, k, v in sorted(al, key=lambda x: -(x[1] * x[2] * x[3])): print('%-34s Schwere %d Kritikalität %d Vertrauen %.1f -> Punkte %.1f' % (n, s, k, v, s * k * v))
PY
step "5. Threat Hunting: Hypothese gegen die Logdaten prüfen (echt)"
python3 - <<'PY'
import re
hyp = 'Ein Angreifer meldet sich nachts mit Passwort statt Schlüssel an'
treffer = [z.strip() for z in open('auth.log') if 'Accepted password' in z]
print('Hypothese:', hyp); print('Treffer:', len(treffer)); [print(' ', t) for t in treffer]
PY
step "6. Telemetrie: Netzverkehr auf dem Loopback mitschneiden und Verbindungen zählen (echt mit tcpdump)"
python3 -m http.server 18081 --bind 127.0.0.1 >/dev/null 2>&1 & SRV=$!; sleep 1
timeout 6 tcpdump -i lo -nn -c 6 'tcp port 18081' -w mit.pcap >/dev/null 2>&1 & TD=$!; sleep 1
python3 -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:18081/').read()" >/dev/null 2>&1; wait $TD 2>/dev/null; kill $SRV 2>/dev/null
echo "Pakete im Mitschnitt: $(tcpdump -nn -r mit.pcap 2>/dev/null | wc -l); Gesprächspartner: $(tcpdump -nn -r mit.pcap 2>/dev/null | grep -c '127.0.0.1.18081') Pakete betreffen Port 18081 auf 127.0.0.1"
step "7. Vulnerability Operations: Behebungsstand und Ausnahmen steuern (Modell)"
python3 - <<'PY'
b = [('CVE-0000-1002 (erfunden)', 'offen', 12), ('CVE-0000-1003 (erfunden)', 'behoben', 3), ('CVE-0000-1004 (erfunden)', 'Ausnahme', 90)]
frist = 14
for n, st, tage in b: print('%-26s %-9s %3d Tage -> %s' % (n, st, tage, 'FRIST ÜBERSCHRITTEN' if st == 'offen' and tage > frist else 'ok'))
PY
step "8. Fehlersuche: fehlende Logs und Alarmrauschen erkennen (Auswertung)"
python3 - <<'PY'
import collections
quellen = {'srv1': 5, 'srv2': 3, 'srv3': 0}; alarme = ['Regel A'] * 90 + ['Regel B'] * 4
for h, n in quellen.items(): print('%-5s %2d Ereignisse %s' % (h, n, '-> KEINE LOGS: Quelle prüfen' if n == 0 else ''))
for r, n in collections.Counter(alarme).most_common(): print('%-7s %3d Alarme -> %s' % (r, n, 'Rauschen: Schwelle/Regel prüfen' if n > 50 else 'ok'))
PY
