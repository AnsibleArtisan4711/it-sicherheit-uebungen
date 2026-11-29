#!/usr/bin/env bash
# Modul 6: Identität und Zugriff. Echt: PBKDF2, TOTP nach RFC 6238 mit hmac, JWT-Prüfung mit hmac, Rollenabgleich; erfundene Konten.
. "$(dirname "$0")/../lab.sh"
lab_up
step "1. IAM-Grundlagen: Rollen, Gruppen und Richtlinien - effektive Rechte berechnen (Modell)"
python3 - <<'PY'
gruppen = {'dev': {'repo:lesen', 'repo:schreiben'}, 'support': {'ticket:lesen', 'ticket:schreiben'}}; benutzer = {'anna': ['dev'], 'ben': ['dev', 'support']}
for u, g in benutzer.items(): print('%-5s Gruppen %-16s effektive Rechte: %s' % (u, g, sorted(set().union(*[gruppen[x] for x in g]))))
PY
step "2. Authentifizierungsfaktoren: TOTP (RFC 6238) selbst berechnen (echt mit hmac/hashlib, fester Zeitpunkt)"
python3 - <<'PY'
import hmac, hashlib, struct, base64
def totp(secret_b32, t, schritt=30, stellen=6):
    k = base64.b32decode(secret_b32); c = struct.pack('>Q', t // schritt); h = hmac.new(k, c, hashlib.sha1).digest(); o = h[-1] & 15
    return '%0*d' % (stellen, (struct.unpack('>I', h[o:o+4])[0] & 0x7fffffff) % 10 ** stellen)
s = base64.b32encode(b'12345678901234567890').decode()
print('Prüfwert RFC 6238 (Zeit 59):', totp(s, 59, stellen=8), '(laut RFC-Testwert 94287082)')
print('Code im Zeitfenster 1:', totp(s, 1_000_000_000), '| im nächsten Fenster:', totp(s, 1_000_000_030))
PY
step "3. SSO und Föderation: signierte Token prüfen (JWT-Aufbau mit HS256, echt mit hmac)"
python3 - <<'PY'
import hmac, hashlib, base64, json
b = lambda d: base64.urlsafe_b64encode(d).rstrip(b'=').decode()
def sign(p, key): kopf = b(json.dumps({'alg': 'HS256', 'typ': 'JWT'}).encode()) + '.' + b(json.dumps(p).encode()); return kopf + '.' + b(hmac.new(key, kopf.encode(), hashlib.sha256).digest())
def pruefe(t, key, jetzt):
    k, p, s = t.split('.'); ok = hmac.compare_digest(s, b(hmac.new(key, (k + '.' + p).encode(), hashlib.sha256).digest()))
    claims = json.loads(base64.urlsafe_b64decode(p + '=' * (-len(p) % 4))); return 'Signatur ' + ('ok' if ok else 'UNGÜLTIG') + ', ' + ('abgelaufen' if claims['exp'] < jetzt else 'gültig')
t = sign({'sub': 'anna', 'exp': 2000}, b'geheim')
print('Token (gekürzt):', t[:30] + '...'); print('Prüfung zur Zeit 1500:', pruefe(t, b'geheim', 1500)); print('Prüfung zur Zeit 2500:', pruefe(t, b'geheim', 2500)); print('falscher Schlüssel:', pruefe(t, b'falsch', 1500))
PY
step "4. PAM: Administrator-Zugriff befristet vergeben und protokollieren (Modell)"
python3 - <<'PY'
import datetime
t0 = datetime.datetime(2026, 11, 29, 9, 0); antraege = [('anna', 'Datenbank-Admin', 60), ('ben', 'Domain-Admin', 480)]
for u, r, minuten in antraege: print('%-5s %-16s %4d Min bis %s -> %s' % (u, r, minuten, (t0 + datetime.timedelta(minutes=minuten)).strftime('%H:%M'), 'genehmigt (JIT)' if minuten <= 120 else 'abgelehnt: länger als 120 Min, Grund nötig'))
PY
step "5. Konto-Lebenszyklus: Joiner, Mover, Leaver gegen den Bestand abgleichen (erfundene Listen)"
python3 - <<'PY'
hr = {'anna': 'Entwicklung', 'ben': 'Vertrieb'}; konten = {'anna': 'Entwicklung', 'ben': 'Entwicklung', 'cem': 'Vertrieb'}
for k, abt in konten.items():
    print('%-4s Konto: %-12s HR: %-12s -> %s' % (k, abt, hr.get(k, '-'), 'LEAVER: Konto sperren' if k not in hr else ('MOVER: Rechte anpassen' if hr[k] != abt else 'ok')))
PY
step "6. Access Reviews: verwaiste und geteilte Konten finden (Auswertung einer Kontoliste)"
cat > konten.csv <<'C'
name,letzter_login,typ
anna,2026-11-28,personal
ben,2025-01-10,personal
service-backup,2026-11-29,dienst
shared-admin,2026-11-27,gemeinsam
C
python3 - <<'PY'
import csv, datetime
heute = datetime.date(2026, 11, 29)
for z in csv.DictReader(open('konten.csv')):
    tage = (heute - datetime.date.fromisoformat(z['letzter_login'])).days
    print('%-15s %-9s %4d Tage -> %s' % (z['name'], z['typ'], tage, 'verwaist (>90 Tage): prüfen/sperren' if tage > 90 else ('gemeinsames Konto: Nachvollziehbarkeit fehlt' if z['typ'] == 'gemeinsam' else 'ok')))
PY
step "7. Verzeichnisdienste: LDAP-Filter und Kerberos-Ablauf (Modell mit erfundenen Einträgen)"
python3 - <<'PY'
v = [{'uid': 'anna', 'ou': 'dev', 'aktiv': True}, {'uid': 'ben', 'ou': 'dev', 'aktiv': False}, {'uid': 'cem', 'ou': 'hr', 'aktiv': True}]
print('Filter (&(ou=dev)(aktiv=TRUE)) ->', [e['uid'] for e in v if e['ou'] == 'dev' and e['aktiv']])
print('Kerberos: 1. Anmeldung am KDC -> TGT; 2. TGT beim KDC gegen Diensttickets tauschen; 3. Dienst prüft Ticket (Passwort geht nicht über das Netz).')
PY
step "8. Fehlersuche: AccessDenied - Prüfreihenfolge als Programm (Gruppe, Richtlinie, MFA, Token)"
python3 - <<'PY'
def pruefe(f):
    for was, ok in [('Konto aktiv', f['aktiv']), ('Gruppe vorhanden', f['gruppe']), ('MFA erfüllt', f['mfa']), ('Token gültig', f['token'])]:
        if not ok: return 'Ursache: ' + was + ' nicht erfüllt'
    return 'kein Fehler gefunden'
for f in [dict(aktiv=True, gruppe=False, mfa=True, token=True), dict(aktiv=True, gruppe=True, mfa=True, token=False)]: print(f, '->', pruefe(f))
PY
