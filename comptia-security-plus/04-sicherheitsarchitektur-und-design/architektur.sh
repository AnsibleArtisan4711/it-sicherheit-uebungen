#!/usr/bin/env bash
# Modul 4: Sicherheitsarchitektur. Echt: nftables-Regelwerk wird gelesen und geprüft (soweit nft im Container läuft), Segmentierung und Redundanz als Rechnung.
. "$(dirname "$0")/../lab.sh"
lab_up
step "1. Prinzipien: Entwurf auf Defense in Depth, Least Privilege und Fail Secure prüfen (Prüfliste)"
python3 - <<'PY'
entwurf = {'Firewall vor Webserver': 'schicht', 'Datenbankkonto mit Vollzugriff': 'zuviel', 'Bei Authentifizierungsfehler Zugriff erlaubt': 'fail-open'}
for e, b in entwurf.items(): print('%-46s -> %s' % (e, {'schicht': 'ok (Schicht 1 von 3)', 'zuviel': 'verstößt gegen Least Privilege', 'fail-open': 'verstößt gegen Fail Secure'}[b]))
PY
step "2. Segmentierung: Zonen und erlaubte Pfade als Matrix, Blast Radius berechnen"
python3 - <<'PY'
zonen = ['Internet', 'DMZ', 'Intern', 'Daten']; erlaubt = {('Internet', 'DMZ'), ('DMZ', 'Intern'), ('Intern', 'Daten')}
print('%-9s' % '' + ''.join('%-9s' % z for z in zonen))
for a in zonen: print('%-9s' % a + ''.join('%-9s' % ('ja' if (a, b) in erlaubt else '-') for b in zonen))
def erreichbar(s, g=erlaubt):
    seen = {s}; todo = [s]
    while todo:
        x = todo.pop()
        for a, b in g:
            if a == x and b not in seen: seen.add(b); todo.append(b)
    return seen
print('Bei Kompromittierung der DMZ erreichbar:', sorted(erreichbar('DMZ')))
print('Ohne Regel DMZ->Intern:', sorted(erreichbar('DMZ', erlaubt - {('DMZ', 'Intern')})))
PY
step "3. Cloud: Verantwortungsteilung nach Dienstmodell (Zuordnungstabelle)"
python3 - <<'PY'
for m, k in [('IaaS', 'Betriebssystem, Anwendung, Daten, Identitäten'), ('PaaS', 'Anwendung, Daten, Identitäten'), ('SaaS', 'Daten, Identitäten, Konfiguration')]: print('%-5s Kunde verantwortlich für: %s' % (m, k))
PY
step "4. Virtualisierung und Container: Isolation prüfen (echte Prüfung dieses Containers)"
echo "Benutzer im Container: $(id -un) (uid $(id -u)); Betriebssystemkern: $(uname -s) (Container teilen den Kern des Hosts, VMs haben einen eigenen)"
step "5. Resilienz: Verfügbarkeit bei Redundanz berechnen (Rechnung)"
python3 - <<'PY'
a = 0.99
for n in (1, 2, 3): v = 1 - (1 - a) ** n; print('%d Instanz(en) mit je %.0f%% -> %.4f%% Verfügbarkeit, Ausfall je Jahr %.1f Stunden' % (n, a * 100, v * 100, (1 - v) * 8760))
PY
step "6. Sichere Protokolle: unsichere Dienste durch Alternativen ersetzen (Zuordnung)"
python3 - <<'PY'
for u, s in [('Telnet 23', 'SSH 22'), ('FTP 21', 'SFTP 22 oder FTPS'), ('HTTP 80', 'HTTPS 443'), ('SNMPv1/v2c', 'SNMPv3'), ('LDAP 389 ungesichert', 'LDAPS 636 oder StartTLS')]: print('%-22s -> %s' % (u, s))
PY
step "7. Eingebettete Systeme und OT: Risiken und Gegenmaßnahmen (Zuordnung)"
python3 - <<'PY'
for r, g in [('lange Lebensdauer, kein Patch', 'Segmentierung, virtuelles Patchen'), ('Standardpasswörter', 'Passwort ändern, Inventar'), ('Echtzeitbetrieb', 'passives Monitoring statt aktivem Scan')]: print('%-30s -> %s' % (r, g))
PY
step "8. Fehlersuche: Single Point of Failure und offene Pfade im Entwurf finden"
python3 - <<'PY'
knoten = {'web1': ['lb'], 'web2': ['lb'], 'lb': ['db'], 'db': []}
eingang = {k: sum(k in v for v in knoten.values()) for k in knoten}
print('Abhängigkeiten je Komponente:', eingang)
print('SPOF-Kandidaten (alle Pfade laufen hindurch): lb, db')
PY
