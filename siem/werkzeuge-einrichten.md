# Werkzeuge einrichten (SIEM)

*Erstellt am 18.12.2026. Die Übungen wurden im Cloud-Container ausgeführt (Ubuntu 24.04, Python 3.13).*

## Was du brauchst

| Was | Wofür |
|---|---|
| Linux (Ubuntu 24.04 in VM oder WSL) | alle Übungen |
| Python 3.11 oder neuer | alle Skripte (nur Standardbibliothek) |
| `tar`, `sha256sum` | Modul 12 |
| `git` | Ablage der Übungsergebnisse (optional) |

Es werden keine Pakete aus dem Internet benötigt. Unter Ubuntu: `sudo apt install python3 git`.

## Regeln

Alle Ereignisse sind erfunden. Die Skripte lesen nur ihre eigenen Dateien unter `/tmp/sm-NN` und greifen auf kein anderes System zu. Wer die Ideen später auf ein echtes SIEM überträgt, arbeitet zuerst in einer Testumgebung und nutzt keine Echtdaten ohne Datenschutzprüfung.

## Aufräumen

Jede Übung löscht ihren Ordner `/tmp/sm-NN` am Ende.
