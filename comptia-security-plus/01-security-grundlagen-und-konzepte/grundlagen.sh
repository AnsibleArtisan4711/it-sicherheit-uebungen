#!/usr/bin/env bash
# Modul 1: Security-Grundlagen. Echte Werkzeuge (sha256sum, openssl, Python) an erfundenen Daten; Kontrolltypen und Zero Trust als kleine Modelle.
. "$(dirname "$0")/../lab.sh"
lab_up
step "1. CIA: Vertraulichkeit (Dateirechte), Integrität (Hash) und Verfügbarkeit (Kopie) an einer Testdatei"
echo "Gehaltsliste (erfunden)" > gehalt.txt; chmod 600 gehalt.txt; echo "Rechte: $(stat -c '%A %U' gehalt.txt) (nur der Besitzer darf lesen und schreiben)"
sha256sum gehalt.txt | tee gehalt.sha256; echo "Gehaltsliste (veraendert)" > gehalt.txt
sha256sum -c gehalt.sha256 2>&1 | sed 's/^/Integritätsprüfung: /'
cp gehalt.txt gehalt.kopie; cmp gehalt.txt gehalt.kopie && echo "Kopie identisch (Verfügbarkeit: Wiederherstellung möglich)"
step "2. AAA und Nichtabstreitbarkeit: Passwortprüfung (PBKDF2), Rollentabelle, Zugriffsprotokoll und Signatur mit openssl"
python3 - <<'PY'
import hashlib, hmac
salt = b'lab-salt'; h = hashlib.pbkdf2_hmac('sha256', b'Sommer2026!', salt, 20000)
def login(u, pw): return u == 'anna' and hmac.compare_digest(hashlib.pbkdf2_hmac('sha256', pw.encode(), salt, 20000), h)
rollen = {'anna': ['lesen', 'schreiben'], 'ben': ['lesen']}
log = []
for u, pw, akt in [('anna', 'Sommer2026!', 'schreiben'), ('anna', 'falsch', 'lesen'), ('ben', 'x', 'lesen')]:
    ok = login(u, pw); erlaubt = ok and akt in rollen.get(u, [])
    log.append('%-5s Authentifizierung=%-5s Aktion=%-10s Autorisierung=%s' % (u, ok, akt, erlaubt))
print('\n'.join(log))
PY
openssl genrsa -out sign.key 2048 2>/dev/null; openssl rsa -in sign.key -pubout -out sign.pub 2>/dev/null
echo "Freigabe Auftrag 4711" > auftrag.txt; openssl dgst -sha256 -sign sign.key -out auftrag.sig auftrag.txt
openssl dgst -sha256 -verify sign.pub -signature auftrag.sig auftrag.txt
echo "Freigabe Auftrag 4712" > auftrag.txt; openssl dgst -sha256 -verify sign.pub -signature auftrag.sig auftrag.txt 2>/dev/null || echo "Signaturprüfung nach Änderung: fehlgeschlagen (Rückgabecode $?)"
step "3. Security Controls: Kontrolltyp und Wirkung zuordnen (Modell mit erfundenen Beispielen)"
python3 - <<'PY'
c = [('Sicherheitsrichtlinie', 'administrativ', 'directive'), ('Firewall-Regel', 'technisch', 'preventive'), ('Log-Auswertung', 'technisch', 'detective'),
     ('Türschloss', 'physisch', 'preventive'), ('Kamera', 'physisch', 'detective'), ('Backup-Restore', 'technisch', 'corrective'), ('Ersatz-Rechenzentrum', 'physisch', 'compensating')]
print('%-22s %-12s %s' % ('Control', 'Kategorie', 'Funktion'))
for n, k, f in c: print('%-22s %-12s %s' % (n, k, f))
PY
step "4. Zero Trust: Entscheidung je Anfrage aus Identität, Gerätezustand und Ressource (Modell)"
python3 - <<'PY'
def entscheide(r):
    if not r['mfa']: return 'verweigern (keine MFA)'
    if not r['gesund']: return 'eingeschränkt (Gerät nicht konform)'
    if r['ressource'] == 'finanz' and r['rolle'] != 'buchhaltung': return 'verweigern (Least Privilege)'
    return 'erlauben'
for r in [dict(mfa=True, gesund=True, ressource='wiki', rolle='dev'), dict(mfa=True, gesund=False, ressource='wiki', rolle='dev'),
          dict(mfa=True, gesund=True, ressource='finanz', rolle='dev'), dict(mfa=False, gesund=True, ressource='wiki', rolle='dev')]:
    print('%-60s -> %s' % (r, entscheide(r)))
PY
step "5. Change Management: Änderungsantrag auf Vollständigkeit prüfen"
python3 - <<'PY'
pflicht = ['Beschreibung', 'Risiko', 'Test', 'Freigabe', 'Rollback', 'Dokumentation']
for nr, felder in [('C-101', pflicht), ('C-102', ['Beschreibung', 'Risiko', 'Freigabe']), ('C-103', ['Beschreibung', 'Test', 'Rollback'])]:
    fehlt = [p for p in pflicht if p not in felder]
    print(nr, 'vollständig' if not fehlt else 'FEHLT: ' + ', '.join(fehlt))
PY
step "6. Kryptografie: Hash, symmetrisch (AES-256-CBC mit PBKDF2), asymmetrisch (RSA) - echt mit openssl"
echo "geheime Nachricht" > klar.txt
openssl enc -aes-256-cbc -pbkdf2 -salt -pass pass:LabPasswort -in klar.txt -out klar.enc
echo "Verschlüsselt: $(stat -c %s klar.enc) Bytes (Klartext $(stat -c %s klar.txt)); Entschlüsselt: $(openssl enc -d -aes-256-cbc -pbkdf2 -pass pass:LabPasswort -in klar.enc)"
openssl enc -d -aes-256-cbc -pbkdf2 -pass pass:Falsch -in klar.enc >/dev/null 2>&1; echo "Mit falschem Passwort Rückgabecode: $? (ungleich 0 = Fehler)"
openssl pkeyutl -encrypt -pubin -inkey sign.pub -in klar.txt -out klar.rsa; openssl pkeyutl -decrypt -inkey sign.key -in klar.rsa
echo -n "abc" | sha256sum; echo -n "abd" | sha256sum
step "7. Deception: Köder-Dienst auf 127.0.0.1 protokolliert Zugriffe (echter Socket)"
python3 - <<'PY'
import socket, threading
srv = socket.socket(); srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1); srv.bind(('127.0.0.1', 0)); srv.listen(3); port = srv.getsockname()[1]
treffer = []
def horche():
    for _ in range(2):
        c, a = srv.accept(); c.sendall(b'SSH-2.0-OpenSSH_8.9 (Koeder)\r\n'); treffer.append(c.recv(64)); c.close()
t = threading.Thread(target=horche); t.start()
for daten in (b'root\r\n', b'admin\r\n'):
    s = socket.create_connection(('127.0.0.1', port)); s.recv(64); s.sendall(daten); s.close()
t.join()
print('Köder meldete', len(treffer), 'Zugriffe, Eingaben:', [x.decode().strip() for x in treffer])
print('Jeder Zugriff auf den Köder ist verdächtig, weil kein Benutzer ihn braucht.')
PY
step "8. Fehlersuche: Szenario in Kontrolltyp, Risiko und Gegenmaßnahme übersetzen"
python3 - <<'PY'
for s, r, g in [('Laptop im Zug liegen gelassen', 'Vertraulichkeit', 'Festplattenverschlüsselung (technisch, preventive)'),
                ('Datei plötzlich verändert', 'Integrität', 'Hash-Prüfung und Dateiüberwachung (technisch, detective)'),
                ('Server fällt aus, kein Ersatz', 'Verfügbarkeit', 'Redundanz und Backup (technisch, corrective)'),
                ('Jemand streitet Freigabe ab', 'Nichtabstreitbarkeit', 'digitale Signatur und Protokoll')]:
    print('%-32s -> %-20s -> %s' % (s, r, g))
PY
