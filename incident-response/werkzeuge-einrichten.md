# Werkzeuge einrichten (Incident Response)

*Erstellt am 18.12.2026. Die Übungen wurden im Cloud-Container ausgeführt (Ubuntu 24.04, Python 3.13, nftables 1.0.9).*

## Was du brauchst

| Was | Wofür |
|---|---|
| Linux (Ubuntu 24.04 in VM oder WSL) | alle Übungen |
| Python 3 | alle Skripte (nur Standardbibliothek) |
| `jq` | JSON-Auswertung (Modul 07) |
| `nft` (Paket `nftables`) | Syntaxprüfung `nft -c` (Modul 05) |
| `chattr` (Paket `e2fsprogs`) und Administratorrechte | Unveränderliche Dateien (Modul 07) |
| ein Editor | Dateien ansehen |

Installation unter Ubuntu: `sudo apt install python3 jq nftables e2fsprogs`.

## Regeln

Alle Daten sind erfunden. Es wird nichts gescannt, keine Firewallregel geladen, keine echte Schadsoftware verwendet. In Modul 06 enthalten die Dateien nur Text, der Persistenz nachbildet; er wird nie ausgeführt. In einer VM oder einem Container arbeiten; `chattr +i` nur im Übungsordner einsetzen.

## Aufräumen

Jede Übung entfernt ihren Ordner `~/ir-NN`. Nach Modul 07 muss die Unveränderlich-Markierung zuerst mit `chattr -i` aufgehoben werden (die Übung tut das).
