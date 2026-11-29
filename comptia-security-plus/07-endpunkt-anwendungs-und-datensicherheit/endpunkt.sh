#!/usr/bin/env bash
# Modul 7: Endpoint, Anwendung und Daten. Echt: Dateirechte, gpg-Verschlüsselung, Backup mit Hash-Prüfung, SPF/DMARC-Auswertung von Textdaten. Erfundene Daten.
. "$(dirname "$0")/../lab.sh"
lab_up
step "1. Endpoint Security: Host-Härtung prüfen (echte Prüfung von Dateirechten und Konfigurationsdatei)"
printf 'PermitRootLogin yes\nPasswordAuthentication yes\nX11Forwarding no\n' > sshd_config.beispiel
python3 - <<'PY'
soll = {'PermitRootLogin': 'no', 'PasswordAuthentication': 'no', 'X11Forwarding': 'no'}
ist = dict(l.split() for l in open('sshd_config.beispiel'))
for k, v in soll.items(): print('%-22s ist=%-4s soll=%-4s %s' % (k, ist[k], v, 'ok' if ist[k] == v else 'ABWEICHUNG'))
PY
touch weltweit.txt; chmod 666 weltweit.txt; find . -maxdepth 1 -perm -o+w -type f | sed 's/^/schreibbar für alle: /'
step "2. Baselines und Patchstand: Sollstände vergleichen (Modell mit erfundenen Versionen)"
python3 - <<'PY'
soll = {'openssl': (3, 0, 13), 'sudo': (1, 9, 15)}; ist = {'openssl': (3, 0, 2), 'sudo': (1, 9, 15)}
for p in soll: print('%-8s Ist %-8s Soll %-8s -> %s' % (p, '.'.join(map(str, ist[p])), '.'.join(map(str, soll[p])), 'ok' if ist[p] >= soll[p] else 'VERALTET'))
PY
step "3. Mobile Geräte und BYOD: Richtlinienprüfung (Modell)"
python3 - <<'PY'
for g, pin, verschl, jb in [('Tablet-A', True, True, False), ('Handy-B', False, True, False), ('Handy-C', True, True, True)]:
    print('%-9s PIN=%-5s verschlüsselt=%-5s manipuliert=%-5s -> %s' % (g, pin, verschl, jb, 'konform' if pin and verschl and not jb else 'nicht konform: Zugriff auf Firmendaten sperren (ggf. Remote Wipe)'))
PY
step "4. Anwendungssicherheit: Geheimnisse im Quelltext finden (echte Mustersuche)"
printf 'DB_HOST = "db.lab.example"\nDB_PASSWORT = "Winter2026!"\napi_token = "tok_live_0000EXAMPLE"\n' > config.py
grep -nE "(PASSWORT|PASSWORD|token|secret)\s*=" config.py | sed 's/"[^"]*"$/"***"/'
echo "Befund: Zugangsdaten gehören in einen Secrets-Speicher oder in Umgebungsvariablen, nicht in den Quelltext."
step "5. Datensicherheit: Maskierung, Tokenisierung und Verschlüsselung gegenüberstellen (echt)"
python3 - <<'PY'
import hashlib
karte = '4111111111111111'
print('Maskiert   :', '*' * 12 + karte[-4:]); print('Tokenisiert:', 'tok_' + hashlib.sha256(b'salz' + karte.encode()).hexdigest()[:10], '(Zuordnung nur im Tresor)')
PY
echo "Klartext mit Personenbezug (erfunden)" > daten.txt
gpg --batch --pinentry-mode loopback --passphrase LabPasswort --symmetric --cipher-algo AES256 -o daten.gpg daten.txt 2>/dev/null; echo "gpg-Datei: $(stat -c %s daten.gpg) Bytes; Klartext lesbar in der Datei: $(grep -c Personenbezug daten.gpg)"
gpg --batch --pinentry-mode loopback --passphrase LabPasswort -d daten.gpg 2>/dev/null
step "6. Backup und Wiederherstellung: Sicherung mit tar, Prüfsumme und Restore-Test (echt)"
mkdir -p quelle && echo "wichtig" > quelle/a.txt && echo "auch wichtig" > quelle/b.txt
tar -czf backup.tgz quelle && sha256sum backup.tgz > backup.sha256 && sha256sum -c backup.sha256 && tar -tzf backup.tgz | sort | sed 's/^/im Archiv: /'
rm -rf quelle && mkdir restore && tar -xzf backup.tgz -C restore && diff <(echo wichtig) restore/quelle/a.txt && echo "Restore-Test bestanden: $(ls restore/quelle | wc -l) Dateien wiederhergestellt"
echo "Ransomware-Schutz: Offline- oder unveränderliche Kopie, sonst wird die Sicherung mit verschlüsselt."
step "7. E-Mail- und Webschutz: SPF und DMARC aus Textdaten auswerten (echte Auswertung erfundener DNS-Einträge)"
python3 - <<'PY'
spf = 'v=spf1 ip4:192.0.2.0/24 include:mail.example -all'; dmarc = 'v=DMARC1; p=none; rua=mailto:dmarc@lab.example'
print('SPF-Richtlinie am Ende:', spf.split()[-1], '->', {'-all': 'hartes Verwerfen', '~all': 'weiches Verwerfen', '?all': 'neutral'}[spf.split()[-1]])
pol = dict(x.strip().split('=') for x in dmarc.split(';'))['p']; print('DMARC-Richtlinie p=%s ->' % pol, {'none': 'nur beobachten (kein Schutz)', 'quarantine': 'Quarantäne', 'reject': 'abweisen'}[pol])
PY
step "8. Fehlersuche: DLP-Alarm und Backup-Fehler eingrenzen (Regelmodell)"
python3 - <<'PY'
import re
for t in ['Rechnung 4111 1111 1111 1111', 'Bestellnummer 1234 5678']:
    print('%-32s -> %s' % (t, 'DLP-Treffer: Kartennummer' if re.search(r'\b(?:\d{4} ?){4}\b', t) else 'kein Treffer'))
for s in ['Backup läuft, aber Restore nie getestet', 'Backup auf demselben Laufwerk']: print('%-42s -> Risiko: %s' % (s, 'unbekannt, ob wiederherstellbar' if 'Restore' in s else 'Ausfall des Laufwerks verliert beides'))
PY
