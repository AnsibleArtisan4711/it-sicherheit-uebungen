# Werkzeuge einrichten (P64)

*Erstellt am 18.12.2026. Alle Skripte liefen nur gegen `127.0.0.1` im Cloud-Container.*

## Was du brauchst

| Was | Wofür |
|---|---|
| Ubuntu 24.04 (VM oder WSL) mit `bash`, `python3`, `curl`, `iproute2` (`ss`) | alle Skripte |
| `nmap` (`sudo apt install nmap`) | Module 4 und 5 |

## Regeln

1. Die Skripte starten ihre Beispielanwendung selbst und sprechen nur `127.0.0.1` an.
2. **Scans und Tests nur gegen eigene Systeme oder mit schriftlichem Auftrag.** Auch ein Portscan im Firmennetz ohne Auftrag kann verboten sein; kläre die Rechtslage selbst.
3. Das Hyper-V-Labor des Lehrplans (zwei VMs am privaten Switch) ist optional und wurde nicht aufgebaut.

## Aufräumen

Die Skripte beenden die Beispielanwendung am Ende; prüfe mit `ss -ltn`, dass kein Port der Übung offen blieb.
