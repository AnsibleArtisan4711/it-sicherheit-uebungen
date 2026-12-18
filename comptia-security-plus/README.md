# CompTIA Security+ Grundlagen (A26)

Übungsreihe zu CompTIA Security+ Grundlagen: Sicherheitskonzepte und Kryptografie, Bedrohungen, Schwachstellenmanagement, Architektur, Netzwerksicherheit, Identität und Zugriff, Endpoint, Anwendung und Daten, Security Operations, Incident Response, Governance, Risiko und Compliance, BCDR und Programm sowie Abschluss-Lab. 12 Module, 110 Unterrichtseinheiten zu 45 Minuten, davon 1 Module mit Priorität 2. Keine Prüfungsfragen. Die Aufgabentexte und Kontrollfragen stammen aus dem Lehrplan A26 (Reihe „Lehrplan-Prompts“, Datei `A26-comptia-security-plus.md`) und sind unverändert; Hinweise, Musterlösungen und Ergänzungen sind Teil der Ausarbeitung und gekennzeichnet.

> **Prüfstand, ehrlich:** **Im Cloud-Container ausgeführt (Ubuntu 24.04.5): echte Werkzeuge auf dem Loopback (`openssl`, `gpg`, `nmap`, `tcpdump`, `nft -c`, `sqlite3`) und Python-Modelle mit erfundenen Daten.** Es wurde kein fremdes System gescannt. Aussagen zu Normen und Prüfungsinhalten sind Fachwissen und nicht bestätigt. Die aktuelle Prüfungsversion wurde nicht geprüft. Es wurde keine externe Quelle gelesen, nur der Excel-Lehrplan. Offene Punkte: [`befehle-nicht-bestaetigt.md`](befehle-nicht-bestaetigt.md); Anmerkungen zum Lehrplan: [`lehrplan-korrekturen.md`](lehrplan-korrekturen.md).

## Umgebung

Es ist kein eigenes Labor vorgegeben; ein Sicherheitslabor mit SIEM, EDR und Firewall wurde **nicht** aufgebaut. Die Skripte arbeiten unter `/tmp/sp26`.

## Module

| Nr. | Modul | Zeit | Prüfstand |
|---|---|---|---|
| 01 | [Security+ Grundlagen und Security Concepts](01-security-grundlagen-und-konzepte/) | 6 h | Skripte im Container ausgeführt (echte Werkzeuge auf dem Loopback und Python-Modelle); keine fremden Systeme geprüft. |
| 02 | [Threats, Attacks und Vulnerabilities](02-bedrohungen-angriffe-und-schwachstellen/) | 7,5 h | Skripte im Container ausgeführt (echte Werkzeuge auf dem Loopback und Python-Modelle); keine fremden Systeme geprüft. |
| 03 | [Vulnerability Management und Mitigations](03-schwachstellenmanagement-und-gegenmassnahmen/) | 6,75 h | Skripte im Container ausgeführt (echte Werkzeuge auf dem Loopback und Python-Modelle); keine fremden Systeme geprüft. |
| 04 | [Security Architecture und Secure Design](04-sicherheitsarchitektur-und-design/) | 7,5 h | Skripte im Container ausgeführt (echte Werkzeuge auf dem Loopback und Python-Modelle); keine fremden Systeme geprüft. |
| 05 | [Network Security und Infrastructure Hardening](05-netzwerksicherheit-und-haertung/) | 7,5 h | Skripte im Container ausgeführt (echte Werkzeuge auf dem Loopback und Python-Modelle); keine fremden Systeme geprüft. |
| 06 | [Identity, Access Management und Authentication](06-identitaet-zugriff-und-authentifizierung/) | 6,75 h | Skripte im Container ausgeführt (echte Werkzeuge auf dem Loopback und Python-Modelle); keine fremden Systeme geprüft. |
| 07 | [Endpoint, Application und Data Security](07-endpunkt-anwendungs-und-datensicherheit/) | 6,75 h | Skripte im Container ausgeführt (echte Werkzeuge auf dem Loopback und Python-Modelle); keine fremden Systeme geprüft. |
| 08 | [Security Operations und Monitoring](08-security-operations-und-monitoring/) | 7,5 h | Skripte im Container ausgeführt (echte Werkzeuge auf dem Loopback und Python-Modelle); keine fremden Systeme geprüft. |
| 09 | [Incident Response, Forensics und Recovery](09-incident-response-forensik-und-wiederherstellung/) | 7,5 h | Skripte im Container ausgeführt (echte Werkzeuge auf dem Loopback und Python-Modelle); keine fremden Systeme geprüft. |
| 10 | [Governance, Risk und Compliance](10-governance-risiko-und-compliance/) | 6,75 h | Skripte im Container ausgeführt (echte Werkzeuge auf dem Loopback und Python-Modelle); keine fremden Systeme geprüft. |
| 11 | [BCDR, Security Program und Management Oversight](11-bcdr-security-programm-und-oversight/) (Priorität 2) | 6 h | Skripte im Container ausgeführt (echte Werkzeuge auf dem Loopback und Python-Modelle); keine fremden Systeme geprüft. |
| 12 | [Security+ Exam Readiness und Abschluss-Lab](12-pruefungsvorbereitung-und-abschlusslab/) (Priorität 3) | 6 h | Skripte im Container ausgeführt (echte Werkzeuge auf dem Loopback und Python-Modelle); keine fremden Systeme geprüft. |

Summe 82,5 Stunden.

## Weitere Dateien

- [werkzeuge-einrichten.md](werkzeuge-einrichten.md): benötigte Werkzeuge und Regeln für das Labor.
- [befehle-nicht-bestaetigt.md](befehle-nicht-bestaetigt.md) und [lehrplan-korrekturen.md](lehrplan-korrekturen.md).
- Seit dem 18.12.2026 hat jedes Modul „Hintergrund“ und „Schritt für Schritt“ mit der Kennzeichnung ausgeführt oder nicht ausgeführt je Aufgabe.

## Aufbau eines Moduls

Ordner `NN-kurzname/` mit `README.md`, der Übung `NN.1-….md` (Lernziele, Voraussetzungen, Grundbegriffe, Aufgaben, Hinweise, Kontrollfragen, einklappbare Musterlösung, Erweiterungen, Quellen), den Skripten und Beispieldaten des Moduls und einem Ordner `beispiele/` mit den echten Ausgaben der Läufe. Die Skripte der Module liegen im jeweiligen Modulordner und binden `../lab.sh` ein. Benötigt: Bash, Python 3, `openssl`, `gpg`, `nmap`, `tcpdump`, `nft`, `tar`. Alles nur im eigenen Labor ausführen.

## Hinweise

- Alle Namen, Adressen, Konten und Zahlen sind erfunden (Dokumentationsadressen).
- Die Skripte arbeiten unter `/tmp/sp26` und räumen am Ende auf.
- Die Ausgaben stammen aus dem Cloud-Container; Zahlen sind Beispielwerte.

## Lizenz

- Skripte: MIT, siehe [`LICENSE`](LICENSE)
- Texte: CC BY 4.0, siehe [`LICENSE-DOCS.md`](LICENSE-DOCS.md)

*Lizenz: Text CC BY 4.0, Skripte MIT, siehe `LICENSE-DOCS.md` und `LICENSE` im Kursordner. Alle Personen, Firmen, Zahlen und Termine sind frei erfunden. CompTIA und Security+ sind Marken von CompTIA, Inc.; Ubuntu ist eine Marke von Canonical Ltd.; Linux ist eine Marke von Linus Torvalds; weitere genannte Produkt- und Firmennamen sind Marken der jeweiligen Inhaber; dieses Dokument steht in keiner Verbindung zu diesen Herstellern und enthält keine Prüfungsfragen.*
