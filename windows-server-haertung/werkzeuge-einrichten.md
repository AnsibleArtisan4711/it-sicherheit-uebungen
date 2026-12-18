# Ausstattung für das Windows-Härtungslabor

*Erstellt am 18.12.2026. Die Python-Skripte wurden im Container geprüft; kein Windows-Befehl wurde ausgeführt.*

## Was du brauchst

| Was | Wofür |
|---|---|
| `srv01` (Windows Server, Domänencontroller und Dateiserver) | alle Module mit Windows-Schritten |
| `cl01` (Windows 11) | Module 3, 11, 13 (Richtlinie, RDP, Fehlersuche) |
| privater Switch `Lab-WinHaertung`, Netz `10.14.0.0/24` | alle Module; Internet nur in einer Vorphase (Security Compliance Toolkit) |
| Python 3 auf einem beliebigen Rechner | die Beispielskripte (`python3 …`); sie lesen nur die mitgelieferten CSV- und INF-Dateien |

## Vorbereiten

1. Baue die VMs nach der Laborbeschreibung und lege auf `cl01` vor jeder Änderung einen Prüfpunkt an. Auf `srv01` als Domänencontroller setzt du **keinen** Prüfpunkt zurück, ohne die Folgen für Active Directory zu kennen.
2. Die Skripte brauchen nur Python 3; `bash run_all.sh` führt alle aus und schreibt die Ausgaben nach `beispiele/`.
3. Lade Baselines nur von der Microsoft-Seite (Security Compliance Toolkit) und prüfe Herkunft und Prüfsumme.

## Testdaten

Alle CSV- und INF-Dateien sind erfunden und unvollständig; Stichtag der Beispiele ist der 20.11.2026.

## Aufräumen

Lösche am Ende die Testkonten und -GPOs, entferne temporäre Firewall-Regeln und Prüfpunkte erst nach der Abnahme.
