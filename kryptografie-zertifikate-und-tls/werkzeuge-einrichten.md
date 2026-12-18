# Ausstattung für das Kryptografie-Labor

*Erstellt am 18.12.2026. Die OpenSSL-Befehle wurden im Container geprüft, nicht in Hyper-V und nicht auf Windows.*

## Was du brauchst

| Was | Wofür |
|---|---|
| `linux01` (Debian 12 oder Ubuntu Server), `192.168.10.10` | alle Module; Pakete `openssl`, `ca-certificates`, `cryptsetup`, `tshark`, `openssh-server`, `curl` |
| zusätzliche leere Platte (VHDX, ca. 5 GB) an `linux01` | Modul 10 (LUKS) |
| `win11-01` (Windows 11 Pro, Enterprise oder Education), `192.168.10.20` | Module 8, 9, 11; zusätzliche leere Platte (VHDX, ca. 5 GB) für Modul 11 |
| privater Switch `Lab-Internal-Net`, Netz `192.168.10.0/24`, statisch | alle Module; Internet nur in einer Vorphase für die Pakete |

## Vorbereiten

1. Baue beide VMs, vergib die Adressen, lege vor Modul 10 und Modul 11 einen Prüfpunkt an (Hyper-V-Manager, **nicht bestätigt**).
2. Arbeite auf `linux01` im Ordner `~/krypto/mNN/`; spätere Module greifen auf frühere zu (Modul 5 auf Modul 3, Modul 8 und 9 auf Modul 7).
3. Ohne Hyper-V kannst du Modul 2 bis 7, 9 (Linux-Teil) und 12 auf jedem Linux-Rechner mit OpenSSL 3 nachvollziehen; `testlabor16.sh` baut `linux01` und `win11-01` in zwei Netzwerk-Namespaces nach (Windows wird dort durch einen Linux-Namespace ersetzt).
4. Setzt dein Rechner einen Proxy (`HTTPS_PROXY`), rufe `curl` im lokalen Test mit `--noproxy '*'` auf.

## Testdaten

Laborkennwörter (`LabKennwort1`, `Kurs2026!`) und alle Schlüssel gelten nur im Labor. Private Schlüssel gehören nie in ein Repository.

## Aufräumen

Lösche `ca.key`, `server.key` und alle `private*.pem` nach dem Kurs, entferne die Einträge aus der `hosts`-Datei, entferne die Lab-CA aus dem Windows-Speicher (`certlm.msc`) und lösche die Prüfpunkte erst nach der Abnahme.
