#!/usr/bin/env bash
# Modul 5: Netzwerksicherheit. Echt: nftables (falls im Container erlaubt), tcpdump auf lo, openssl s_server/s_client, Python-Regelprüfung. Nur Loopback und Dokumentationsadressen.
. "$(dirname "$0")/../lab.sh"
lab_up
step "1. Firewall: Regelwerk (nftables-Syntax) schreiben und auf Syntax prüfen"
cat > fw.nft <<'N'
table inet filter {
  chain input {
    type filter hook input priority 0; policy drop;
    ct state established,related accept
    iif lo accept
    tcp dport 22 ip saddr 192.0.2.0/24 accept
    tcp dport { 80, 443 } accept
  }
}
N
nft -c -f fw.nft; echo "Syntaxprüfung nft -c: Rückgabecode $? (0 = Syntax in Ordnung; das Regelwerk wurde nur geprüft, nicht geladen)"
python3 - <<'PY'
regeln = [('tcp', 22, '192.0.2.0/24'), ('tcp', 80, 'alle'), ('tcp', 443, 'alle')]
import ipaddress
def pruefe(proto, port, quelle):
    for p, d, q in regeln:
        if p == proto and d == port and (q == 'alle' or ipaddress.ip_address(quelle) in ipaddress.ip_network(q)): return 'erlaubt'
    return 'verworfen (policy drop)'
for t in [('tcp', 22, '192.0.2.50'), ('tcp', 22, '203.0.113.5'), ('tcp', 443, '203.0.113.5'), ('tcp', 3306, '192.0.2.50')]: print(t, '->', pruefe(*t))
PY
step "2. IDS-Prinzip: Signatur- gegen Anomalieerkennung an einem Beispielprotokoll"
python3 - <<'PY'
zeilen = ['GET /index.html', "GET /item?id=1' OR '1'='1", 'GET /index.html', 'GET /../../etc/passwd'] + ['GET /login'] * 12
sig = ["' OR '", '../']
for z in zeilen[:4]: print('%-32s Signatur: %s' % (z, 'TREFFER' if any(s in z for s in sig) else '-'))
print('Anomalie: /login wurde %d-mal in kurzer Zeit abgerufen (Schwelle 10) -> %s' % (zeilen.count('GET /login'), 'Alarm' if zeilen.count('GET /login') > 10 else 'ok'))
PY
step "3. VPN und Remote Access: Tunnelvergleich an Parametern (Zuordnung) und echter Schlüsselaustausch mit openssl"
python3 - <<'PY'
for n, z, a in [('Site-to-Site', 'zwei Netze', 'Gateway-Zertifikat/PSK'), ('Remote Access', 'ein Benutzer ins Netz', 'MFA + Gerätezustand')]: print('%-14s Ziel: %-24s Anmeldung: %s' % (n, z, a))
print('Split Tunneling: nur Firmennetz im Tunnel (weniger Last, aber Internetverkehr ungeschützt); Full Tunnel: alles im Tunnel.')
PY
openssl genpkey -algorithm X25519 -out a.key 2>/dev/null; openssl genpkey -algorithm X25519 -out b.key 2>/dev/null
openssl pkey -in a.key -pubout -out a.pub; openssl pkey -in b.key -pubout -out b.pub
A=$(openssl pkeyutl -derive -inkey a.key -peerkey b.pub | sha256sum | cut -c1-16); B=$(openssl pkeyutl -derive -inkey b.key -peerkey a.pub | sha256sum | cut -c1-16)
echo "Gemeinsames Geheimnis (nur Anfang des Hashes): A=$A B=$B -> $([ "$A" = "$B" ] && echo gleich || echo ungleich)"
step "4. NAC und 802.1X: Zugangsentscheidung nach Zertifikat und Gerätezustand (Modell)"
python3 - <<'PY'
for g, z, ok in [('Laptop-01', True, True), ('Drucker-7', False, True), ('Fremdgerät', False, False)]:
    print('%-11s Zertifikat=%-5s konform=%-5s -> %s' % (g, z, ok, 'Firmennetz' if z and ok else ('Drucker-VLAN (MAC-Ausnahme)' if ok else 'Gastnetz/Quarantäne')))
PY
step "5. WLAN: Verfahren nach Sicherheit ordnen (Zuordnung) und Evil-Twin-Erkennung an einer Liste"
python3 - <<'PY'
for v, b in [('WEP', 'unsicher'), ('WPA2-PSK', 'ok mit langem Passwort'), ('WPA2/WPA3-Enterprise', 'empfohlen für Firmen'), ('offenes Netz', 'nur mit Zusatzschutz')]: print('%-22s %s' % (v, b))
aps = [('FirmenWLAN', 'aa:00:00:00:00:01', 'WPA2-Enterprise'), ('FirmenWLAN', 'bb:00:00:00:00:99', 'offen')]
bekannt = {'aa:00:00:00:00:01'}
for s, m, sic in aps: print('%-11s %s %-16s -> %s' % (s, m, sic, 'ok' if m in bekannt else 'ROGUE/EVIL TWIN: gleiche SSID, unbekannte MAC'))
PY
step "6. Sichere Netzwerkdienste: TLS-Server und -Client auf 127.0.0.1 (echt), Protokollversion und Zertifikat"
openssl req -x509 -newkey rsa:2048 -nodes -keyout s.key -out s.crt -subj "/CN=lab.example" -days 2 2>/dev/null
openssl s_server -accept 14443 -cert s.crt -key s.key -www -tls1_2 >/dev/null 2>&1 & SRV=$!; sleep 1
echo | openssl s_client -connect 127.0.0.1:14443 -tls1_2 2>/dev/null | grep -E "^(New, |Protocol|    Protocol)" | head -2
if echo | openssl s_client -connect 127.0.0.1:14443 -tls1_3 >/dev/null 2>&1; then echo "TLS 1.3: verbunden"; else echo "TLS 1.3: abgelehnt (der Server erlaubt nur TLS 1.2)"; fi
kill $SRV 2>/dev/null
step "7. Proxy und Load Balancer: TLS-Terminierung und Weiterleitung (Entscheidungsmodell)"
python3 - <<'PY'
for n, t in [('Reverse Proxy', 'schützt Server, kann WAF und TLS-Terminierung übernehmen'), ('Forward Proxy', 'filtert ausgehende Anfragen der Benutzer'), ('Load Balancer', 'verteilt Last; prüft Zustand der Server')]: print('%-14s %s' % (n, t))
PY
step "8. Fehlersuche: Verbindung scheitert - Ursache nach Symptom eingrenzen (echte Verbindungsversuche auf Loopback)"
python3 - <<'PY'
import socket
for port, was in [(14444, 'nichts hört zu'), ]:
    s = socket.socket(); s.settimeout(1)
    try: s.connect(('127.0.0.1', port)); print(port, 'verbunden')
    except ConnectionRefusedError: print('Port %d: Verbindung abgelehnt (RST) -> Dienst läuft nicht (%s), Firewall hätte meist Zeitüberschreitung ohne Antwort' % (port, was))
    except socket.timeout: print('Zeitüberschreitung -> verworfene Pakete (Firewall)')
PY
