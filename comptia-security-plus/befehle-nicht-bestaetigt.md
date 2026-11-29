# Befehle und Aussagen, die nicht bestätigt sind

Prüfliste für den ersten Durchlauf in den Hyper-V-VMs: Befund und Datum eintragen, danach den Hinweis in der Übung entfernen. Legende: **Q** = gegen Quelle gelesen; **L** = im Labor (Container) ausgeführt; **–** = weder noch.

| Modul | Befehl oder Aussage | Status | Nächster Schritt |
|---|---|---|---|
| alle | Aufbau eines **Sicherheitslabors** mit SIEM, EDR, Firewall-Appliance, Verzeichnisdienst und Zielsystemen | – | nach Wunsch aufbauen; die Skripte brauchen es nicht |
| alle | Alle **Aussagen zu Normen, Gesetzen, Prüfungsinhalten und Herstellerprodukten** (z. B. Begriffe, Fristen, Port- und Protokollangaben, Rechtsgrundlagen) | **nicht ausgeführt, nicht bestätigt**; Fachwissen | in der aktuellen Dokumentation, in Normen und mit Rechtsberatung prüfen |
| 01 bis 12 | `bash` und `python3` (Auswertungen, Rechnungen, Modelle mit erfundenen Daten) | **echt** ausgeführt (Ubuntu 24.04.5, Container); die Entscheidungsregeln sind **Modelle** | an eigenen Daten wiederholen |
| 01, 02, 05, 06, 09, 12 | `openssl` (Hash, Signatur, AES-256-CBC, RSA, X25519-Ableitung, `s_server`/`s_client`), `sha256sum` | **echt** ausgeführt auf Testdateien und dem Loopback | mit eigenen Zertifikaten und Schlüsseln wiederholen |
| 03 | `nmap` gegen `127.0.0.1` (ein Port) | **echt** ausgeführt; **nur Loopback**, kein fremdes System | nur im eigenen Netz und mit Erlaubnis anwenden |
| 05 | `nft -c` (Syntaxprüfung eines Regelwerks) | **echt** ausgeführt als Prüfung; das Regelwerk wurde **nicht geladen** | in einer VM laden und testen |
| 07 | `gpg` (symmetrische Verschlüsselung), `tar` | **echt** ausgeführt auf Testdateien | mit eigenen Schlüsseln wiederholen |
| 08 | `tcpdump` auf dem Loopback | **echt** ausgeführt; Mitschnitt eines lokalen HTTP-Aufrufs | in eigenen Netzen mit Erlaubnis |
| alle | SIEM-, EDR-, SOAR-, Cloud- und Verzeichnisprodukte; Hardware-Firewalls; Funknetze | **nicht installiert, nicht ausgeführt**; nur Konzeptmodelle | im eigenen Labor üben |
