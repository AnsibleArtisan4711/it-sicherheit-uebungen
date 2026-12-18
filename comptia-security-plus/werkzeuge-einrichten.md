# Werkzeuge einrichten (A26)

*Erstellt am 18.12.2026.*

## Was du brauchst

| Was | Wofür |
|---|---|
| Linux-Rechner oder VM mit `bash`, `python3`, `openssl`, `gpg`, `nmap`, `tcpdump`, `nftables`, `sqlite3` | alle Skripte, sie arbeiten nur auf dem Loopback |

## Regeln

Nie gegen fremde Systeme scannen oder testen; Scans nur gegen `127.0.0.1` oder eigene Test-VMs im abgeschotteten Labor.

## Aufräumen

Die Skripte legen keine Dateien außerhalb des Modulordners an.
