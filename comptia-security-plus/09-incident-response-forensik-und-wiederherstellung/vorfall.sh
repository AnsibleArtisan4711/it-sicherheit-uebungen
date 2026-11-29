#!/usr/bin/env bash
# Modul 9: Incident Response und Forensik. Echt: Hashing von Beweisdateien, Zeitlinie aus Logs, Eindämmung mit Dateirechten, Restore-Test. Erfundener Vorfall, nur im Labor.
. "$(dirname "$0")/../lab.sh"
lab_up
step "1. IR-Lebenszyklus: Phasen und Aufgaben dem Vorfall zuordnen (Zuordnung)"
python3 - <<'PY'
for p, a in [('Vorbereitung', 'Kontaktliste, Playbooks, Logquellen'), ('Identifikation', 'Alarm prüfen, Umfang schätzen'), ('Eindämmung', 'Host isolieren, Konto sperren'), ('Beseitigung', 'Ursache entfernen, Passwörter rotieren'), ('Wiederherstellung', 'aus Sicherung, überwachen'), ('Nachbereitung', 'Zeitlinie, Lehren, Maßnahmen')]: print('%-18s %s' % (p, a))
PY
step "2. Klassifikation: Ereignis, Vorfall und Schwere nach Auswirkung bestimmen (Regelmodell)"
python3 - <<'PY'
def klasse(e):
    if not e['bestaetigt']: return 'Ereignis (beobachten)'
    return 'Vorfall, Schwere %s' % ('hoch' if e['daten'] or e['systeme'] > 5 else 'mittel' if e['systeme'] > 1 else 'niedrig')
for e in [dict(n='Einzelner Fehlversuch', bestaetigt=False, daten=False, systeme=0), dict(n='Malware auf einem Laptop', bestaetigt=True, daten=False, systeme=1), dict(n='Datenabfluss Kundenliste', bestaetigt=True, daten=True, systeme=2)]: print('%-26s -> %s' % (e['n'], klasse(e)))
PY
step "3. Eindämmung: Zugriff auf eine Freigabe entziehen und Wirkung prüfen (echte Dateirechte)"
mkdir freigabe && echo "Kundenliste (erfunden)" > freigabe/kunden.txt; chmod 755 freigabe
echo "vorher : $(stat -c '%A' freigabe) (andere dürfen lesen)"; chmod 700 freigabe; echo "nachher: $(stat -c '%A' freigabe) (nur der Besitzer)"
echo "Kurzfristig: isolieren, Konto sperren. Langfristig: Ursache beseitigen und Härtung."
step "4. Beweissicherung: Hash vor dem Kopieren, Kopie prüfen, Protokoll der Beweiskette (echt)"
echo "verdächtige Datei" > beweis.bin; H1=$(sha256sum beweis.bin | cut -c1-64); cp -p beweis.bin beweis.kopie; H2=$(sha256sum beweis.kopie | cut -c1-64)
echo "Original : $H1"; echo "Kopie    : $H2"; [ "$H1" = "$H2" ] && echo "Hashwerte gleich: Kopie unverändert"
printf 'wer=anna was=Sicherung von beweis.bin sha256=%s\n' "$H1" > beweiskette.txt; cat beweiskette.txt
step "5. Zeitlinie: Ereignisse aus mehreren Protokollen zusammenführen (echt)"
cat > a.log <<'L'
08:01:09 Anmeldung cem von 203.0.113.7
08:14:30 Neuer Dienst installiert auf srv1
L
cat > b.log <<'L'
08:03:00 Große Datei von srv1 nach 203.0.113.7 übertragen
08:20:00 Virenscanner deaktiviert auf srv1
L
sort a.log b.log | nl -w2 -s'. '
step "6. Beseitigung: Zugangsdaten rotieren - alte Hashes verwerfen (echt mit hashlib)"
python3 - <<'PY'
import hashlib
alt = hashlib.pbkdf2_hmac('sha256', b'Winter2026!', b's1', 1000).hex()[:12]; neu = hashlib.pbkdf2_hmac('sha256', b'Neu-Lang-9Zx!', b's2', 1000).hex()[:12]
print('alter Hash (Anfang):', alt, '| neuer Hash (Anfang):', neu, '| gleich:', alt == neu)
print('Nach der Rotation sind erbeutete alte Zugangsdaten wertlos.')
PY
step "7. Wiederherstellung: Daten zurückspielen und Prüfsumme vergleichen (echt)"
echo "Bestand 4711" > produktiv.dat; sha256sum produktiv.dat > soll.sha; cp produktiv.dat sicherung.dat; : > produktiv.dat
cp sicherung.dat produktiv.dat; sha256sum -c soll.sha
step "8. Fehlersuche: widersprüchliche Indikatoren ordnen - Hypothesen gegen Belege (Auswertung)"
python3 - <<'PY'
h = {'H1 Spraying mit Treffer': ['Fehlversuche von 203.0.113.7', 'Erfolg nach 3 Versuchen'], 'H2 Mitarbeiter hat Passwort vergessen': ['Fehlversuche von 203.0.113.7']}
for k, b in h.items(): print('%-38s Belege: %d -> %s' % (k, len(b), 'wahrscheinlicher' if len(b) > 1 else 'durch Quelle 203.0.113.7 (extern) kaum erklärbar'))
PY
