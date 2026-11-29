#!/usr/bin/env bash
# Modul 3: Schwachstellenmanagement. Echt: nmap und Python gegen 127.0.0.1 und erfundene Befunddateien; CVSS und Prioritäten als Rechnung.
. "$(dirname "$0")/../lab.sh"
lab_up
step "1. Asset-Inventar: Dienste auf 127.0.0.1 mit nmap erfassen (echter Scan, nur Loopback)"
python3 -m http.server 18080 --bind 127.0.0.1 >/dev/null 2>&1 & SRV=$!; sleep 1
nmap -Pn -p 18080 127.0.0.1 2>&1 | grep -E "^(PORT|18080)"
kill $SRV 2>/dev/null
step "2. Scan-Arten: Befunde mit und ohne Anmeldedaten vergleichen (erfundene Ergebnisse)"
python3 - <<'PY'
ohne = {'ssh': 'offen', 'web': 'Server-Version sichtbar'}
mit = dict(ohne, **{'openssl': '3.0.2 veraltet', 'sudo': 'Konfigurationsfehler', 'kernel': 'Patchstand 6 Monate alt'})
print('ohne Anmeldedaten:', len(ohne), 'Befunde:', list(ohne)); print('mit  Anmeldedaten:', len(mit), 'Befunde:', list(mit))
print('False Positive im Beispiel: "Server-Version sichtbar" ist nur ein Hinweis, keine Schwachstelle, wenn die Version aktuell ist.')
PY
step "3. CVSS und Priorisierung: Basiswert mit Geschäftskontext kombinieren (Rechnung, erfundene Befunde)"
python3 - <<'PY'
b = [('CVE-0000-1001 (erfunden)', 9.8, 'intern, Testsystem', 1, False), ('CVE-0000-1002 (erfunden)', 7.5, 'Internet, Kundenportal', 3, True), ('CVE-0000-1003 (erfunden)', 5.3, 'Internet, Kundenportal', 3, False)]
for n, cvss, ort, krit, exploit in sorted(b, key=lambda x: -(x[1] * x[3] * (1.5 if x[4] else 1))):
    print('%-26s CVSS %.1f Kritikalität %d Exploit bekannt %-5s -> Priorität-Wert %.1f' % (n, cvss, krit, exploit, cvss * krit * (1.5 if exploit else 1)))
PY
step "4. Patch und Remediation: Maßnahme nach Möglichkeit wählen (Regelmodell)"
python3 - <<'PY'
for n, patch, aufschub in [('Webserver', True, True), ('Altes Messgerät', False, False), ('Datenbank', True, False)]:
    print('%-16s -> %s' % (n, 'patchen' if patch and aufschub else ('Wartungsfenster, kompensieren bis dahin' if patch else 'isolieren oder ablösen')))
PY
step "5. Kompensierende Kontrollen und Ausnahmen: Ausnahme mit Ablaufdatum prüfen"
python3 - <<'PY'
import datetime
heute = datetime.date(2026, 11, 29)
for n, bis, kontrolle in [('Altes Messgerät', datetime.date(2027, 3, 31), 'VLAN-Isolation + Firewall-Regel'), ('Testserver', datetime.date(2026, 9, 30), 'keine')]:
    print('%-16s Ausnahme bis %s Kontrolle: %-32s -> %s' % (n, bis, kontrolle, 'gültig' if bis >= heute and kontrolle != 'keine' else 'ABGELAUFEN/UNZUREICHEND'))
PY
step "6. Secure Coding: unsichere Muster in Quelltext finden (einfache statische Analyse mit ast)"
cat > app.py <<'A'
import os
def lade(name):
    return eval(name)
def start(cmd):
    os.system(cmd)
A
python3 - <<'PY'
import ast
for n in ast.walk(ast.parse(open('app.py').read())):
    if isinstance(n, ast.Call):
        f = n.func; name = f.id if isinstance(f, ast.Name) else (f.attr if isinstance(f, ast.Attribute) else '')
        if name in ('eval', 'exec', 'system'): print('Zeile %d: Aufruf von %s (Eingabe prüfen: Injektionsrisiko)' % (n.lineno, name))
PY
step "7. Threat Intelligence: Indikatoren aus einem Feed mit dem eigenen Protokoll abgleichen"
python3 - <<'PY'
feed = {'203.0.113.7': 'Spraying-Quelle (erfunden)', '198.51.100.99': 'Botnetz (erfunden)'}
log = ['2026-11-29 08:01 anna von 203.0.113.7', '2026-11-29 08:05 ben von 192.0.2.10']
for z in log:
    ip = z.split()[-1]; print(z, '->', 'TREFFER: ' + feed[ip] if ip in feed else 'kein Treffer')
PY
step "8. Fehlersuche: Befund ohne Verantwortlichen und nicht patchbares System strukturieren"
python3 - <<'PY'
for f, owner, patchbar in [('Veraltetes TLS auf Drucker', None, False), ('Offener Port 23 auf Switch', 'netz-team', True)]:
    print('%-28s Owner=%-10s -> %s' % (f, owner, ('Owner klären, ' if not owner else '') + ('Patch planen' if patchbar else 'isolieren, Risiko dokumentieren')))
PY
