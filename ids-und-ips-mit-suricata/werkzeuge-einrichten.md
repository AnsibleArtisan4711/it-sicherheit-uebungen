# Ausstattung für das Labor IDS und IPS mit Suricata

*Erstellt am 18.12.2026. Die Skripte wurden im Container auf der Loopback-Schnittstelle geprüft, nicht in Hyper-V.*

## Was du brauchst

| Was | Wofür |
|---|---|
| ein Wegwerf-Linux-Rechner (Ubuntu 24.04 im Test), `root` | alle Module |
| Pakete `suricata` (im Test 7.0.3), `tcpdump`, `jq`, `curl`, `openssl`, `python3` | Module 1 bis 8 |
| freie Ports 8080, 8443 und 53 auf `127.0.0.1` | Test-Server der Skripte |
| optional: Hyper-V-VM `ids01` | echtes Labor, im Kurs nicht aufgebaut |
| Internet für `suricata-update` | nur zum Nachprüfen der Textdateien, im Kurs nicht ausgeführt |

## Vorbereiten

1. `sudo apt install suricata tcpdump jq curl openssl python3`. Der Dienst `suricata` des Pakets muss nicht laufen; die Skripte rufen Suricata selbst im Offline-Modus (`-r`) auf.
2. Alle Skripte nacheinander: `sudo bash run_all.sh` im Kursordner. Die Skripte räumen am Ende Prozesse und Dateien unter `/tmp/p62` auf.
3. **Nur eigene Systeme untersuchen.** Die Skripte erzeugen Verkehr nur auf der Loopback-Schnittstelle.

## Testdaten

Namen, Adressen, Regeln und Mitschnitte sind erfunden und gelten nur im Labor.

## Aufräumen

Prüfe nach den Läufen: `pgrep -af 'http.server 8080|s_server|tcpdump'` (keine Treffer), `ls /tmp/p62` (muss fehlen).
