#!/usr/bin/env bash
# Modul 12: Wiederholung und Abschluss-Lab. Gemischtes Szenario mit echten Werkzeugen (Hash, openssl, Log-Auswertung) und Zeitplanung; keine Prüfungsfragen.
. "$(dirname "$0")/../lab.sh"
lab_up
step "1. Domänenübersicht: Themen den fünf Bereichen zuordnen (eigene Zuordnung ohne Gewichte)"
python3 - <<'PY'
for d, t in [('Allgemeine Konzepte', 'CIA, AAA, Controls, Zero Trust, Krypto'), ('Bedrohungen und Gegenmaßnahmen', 'Malware, Angriffe, Schwachstellen'), ('Architektur', 'Segmentierung, Cloud, Resilienz'), ('Betrieb und Reaktion', 'SIEM, IR, Forensik'), ('Governance und Programm', 'Risiko, Compliance, Awareness, BCDR')]: print('%-32s %s' % (d, t))
PY
step "2. Zeitbudget für praktische Aufgaben: Reihenfolge und Zeit je Aufgabe planen (Rechnung)"
python3 - <<'PY'
gesamt = 90; aufg = [('Praxisaufgabe 1', 8), ('Praxisaufgabe 2', 8), ('Praxisaufgabe 3', 8)]; fragen = 60
print('Gesamtzeit %d Min; Reserve 10 Min; verbleibend für Aufgaben und Fragen: %d Min' % (gesamt, gesamt - 10))
print('Faustregel (Eigenvorschlag): Praxisaufgaben ans Ende, übrige Fragen zuerst; etwa %.1f Min je Frage bei %d Fragen (Annahme)' % ((gesamt - 10 - sum(m for _, m in aufg)) / fragen, fragen))
PY
step "3. Ports und Protokolle: Wiederholungstabelle aus einer Datei lesen und abfragen (echt)"
cat > ports.csv <<'C'
port,dienst,sicher
22,SSH,ja
23,Telnet,nein
25,SMTP,nein
443,HTTPS,ja
636,LDAPS,ja
C
python3 - <<'PY'
import csv
for z in csv.DictReader(open('ports.csv')): print('%-4s %-7s %s' % (z['port'], z['dienst'], 'verschlüsselt' if z['sicher'] == 'ja' else 'unverschlüsselt (Alternative prüfen)'))
PY
step "4. Krypto-Wiederholung: Signatur, Hash und Verschlüsselung in einem Ablauf (echt mit openssl)"
echo "Vertrag v1" > vertrag.txt; openssl genrsa -out k.pem 2048 2>/dev/null; openssl rsa -in k.pem -pubout -out k.pub 2>/dev/null
openssl dgst -sha256 -sign k.pem -out v.sig vertrag.txt; openssl dgst -sha256 -verify k.pub -signature v.sig vertrag.txt
openssl enc -aes-256-cbc -pbkdf2 -pass pass:Lab -in vertrag.txt -out vertrag.enc && echo "verschlüsselt: $(stat -c %s vertrag.enc) Bytes"
step "5. Abschluss-Lab, Teil 1: Phishing-Mail melden und bewerten, danach Konto-Anmeldungen auswerten"
cat > mail.eml <<'M'
From: "Chef" <chef@lab-firma.invalid>
Subject: Eilig: Überweisung freigeben
Content-Type: text/plain

Bitte sofort 9.800 EUR an IBAN DE00 0000 0000 0000 0000 00 überweisen.
M
cat > anmeldungen.log <<'L'
09:00:01 cem Failed 203.0.113.7
09:00:03 cem Failed 203.0.113.7
09:00:05 cem Failed 203.0.113.7
09:00:08 cem Accepted 203.0.113.7
L
python3 - <<'PY'
import email
m = email.message_from_file(open('mail.eml')); b = m.get_payload()
print('Phishing/BEC-Merkmale:', [x for x, t in [('Dringlichkeit', 'Eilig' in m['Subject'] or 'sofort' in b), ('Geldforderung', 'EUR' in b), ('externe Absenderdomäne', not m['From'].endswith('lab.example>'))] if t])
fehl = sum('Failed' in z for z in open('anmeldungen.log')); print('Fehlversuche vor Erfolg:', fehl, '-> Konto cem als kompromittiert behandeln')
PY
step "6. Abschluss-Lab, Teil 2: Eindämmung, Beweissicherung, Wiederherstellung und Lehren (Checkliste mit echter Hash-Prüfung)"
echo "Server-Abbild" > srv.img; sha256sum srv.img > srv.sha; sha256sum -c srv.sha
python3 - <<'PY'
for i, s in enumerate(['Konto cem sperren und Sitzungen beenden', 'Quelle 203.0.113.7 an der Firewall blocken (nach Freigabe)', 'Beweise sichern (Hash, Beweiskette)', 'Passwörter rotieren, MFA erzwingen', 'Wiederherstellung prüfen und Monitoring verschärfen', 'Lessons Learned: Meldung der Mail, Schulung, SIEM-Regel für Fehlversuch+Erfolg'], 1): print('%d. %s' % (i, s))
PY
step "7. Strategie: Fragen nach Schlüsselwörtern lesen (Modell mit eigenen Beispielsätzen, keine Prüfungsfragen)"
python3 - <<'PY'
for s, h in [('Welche Maßnahme ist AM BESTEN geeignet ...', 'kleinste Lösung, die das Ziel erreicht'), ('Was sollte ZUERST geschehen ...', 'Reihenfolge des Lebenszyklus beachten'), ('... NICHT geeignet', 'Verneinung markieren')]: print('%-48s -> %s' % (s, h))
PY
step "8. Berufsbild: Rollen und Lernpfade (Zuordnung, ohne Gewähr)"
python3 - <<'PY'
for r, n in [('SOC-Analyst', 'SIEM, Triage, IR-Grundlagen'), ('Security-Administrator', 'Härtung, IAM, Patchen'), ('Cybersecurity-Spezialist', 'Architektur, Risiko, Programm')]: print('%-26s %s' % (r, n))
PY
