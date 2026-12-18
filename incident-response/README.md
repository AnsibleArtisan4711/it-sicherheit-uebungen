# Incident Response (A29): Lernreihe mit Übungen

Zwölf Module zu Incident Response: Begriffe und Lebenszyklus, Vorbereitung, Erkennung und Aufnahme, Eingrenzung, Eindämmung, Beseitigung und Wiederherstellung, Forensik und Beweissicherung, Kommunikation, Werkzeuge (SIEM, EDR, SOAR), Cloud und Identität, Datenschutz und Legal Hold, Nachbetrachtung und BCDR. Zu jedem Modul gehört eine Übung mit Hintergrund, Grundbegriffen, Aufgaben und nummerierten Schritten. Alle Beispiele laufen mit erfundenen Daten in einem Übungsordner; ein SIEM, EDR oder SOAR wird nicht betrieben, ihre Logik wird mit kurzen Python-Skripten nachgebildet.

> **Prüfstand, ehrlich:** **Die Befehle wurden im Cloud-Container ausgeführt** (Ubuntu 24.04): Python-Skripte mit erfundenen Protokollen, `sha256sum`, `jq`, `find`, `chattr` und `nft -c` (nur Syntaxprüfung, keine Regel geladen). Die Ausgaben stammen aus diesem Lauf. **Nicht ausgeführt und nicht nachgebildet:** echte SIEM-, EDR- und SOAR-Produkte, Speicherabbilder, Cloud-Konsolen, Identitätsdienste. Die Übungen wurden mit keinem Lernenden erprobt und nicht von einer Fachperson durchgesehen. Offene Punkte: [befehle-nicht-bestaetigt.md](befehle-nicht-bestaetigt.md) und [lehrplan-korrekturen.md](lehrplan-korrekturen.md).

## Umgebung

Eine Linux-Umgebung (Ubuntu 24.04 in VM oder WSL) mit Python 3, `jq`, `nft` und einem Editor. Ein Netzlabor ist nicht nötig; es wird nichts gescannt und keine Regel aktiviert. Es gibt keine grafische Oberfläche der Übungen: Dateien werden im Editor angesehen, Befehle im Terminal ausgeführt. Die Einrichtung steht in [werkzeuge-einrichten.md](werkzeuge-einrichten.md).

## Module

| Nr. | Thema | Dauer | Prio | Prüfstand |
|---|---|---|---|---|
| [01](01-grundlagen-begriffe-und-lifecycle/) | Grundlagen: Incident Response, Begriffe und IR-Lifecycle | 6,75 h (9 UE) | 1 | im Container ausgeführt |
| [02](02-vorbereitung-playbooks-assets-und-kontakte/) | IR-Vorbereitung: Playbooks, Assets, Kontakte und Bereitschaft | 6,75 h (9 UE) | 1 | im Container ausgeführt |
| [03](03-erkennung-und-aufnahme/) | Erkennung und Aufnahme: Alarme, Triage-Eingang und Fallbearbeitung | 6,75 h (9 UE) | 1 | im Container ausgeführt |
| [04](04-triage-und-eingrenzung/) | Triage und Eingrenzung: Auswirkung, Umfang, Priorität und Hypothesen | 6,75 h (9 UE) | 1 | im Container ausgeführt |
| [05](05-eindaemmung/) | Eindämmung: Strategien, Abwägungen und Wirksamkeitsprüfung | 6,75 h (9 UE) | 1 | im Container ausgeführt; keine Regel geladen |
| [06](06-beseitigung-und-wiederherstellung/) | Beseitigung und Wiederherstellung | 6,75 h (9 UE) | 1 | im Container ausgeführt |
| [07](07-forensik-und-beweissicherung/) | Forensik-Grundlagen und Beweissicherung | 6,75 h (9 UE) | 2 | im Container ausgeführt; kein Speicherabbild |
| [08](08-kommunikation-und-krisenmanagement/) | Kommunikation, Beteiligte und Krisenmanagement | 6,75 h (9 UE) | 1 | im Container ausgeführt |
| [09](09-werkzeuge-siem-edr-soar/) | Werkzeuge: SIEM, EDR, SOAR und Fallverwaltung | 6,75 h (9 UE) | 2 | mit Python nachgebildet, keine Produkte |
| [10](10-cloud-identitaet-und-arbeitsplatz/) | Cloud, Identität und moderner Arbeitsplatz | 6,75 h (9 UE) | 1 | mit Python nachgebildet, keine Dienste |
| [11](11-compliance-datenschutz-und-legal-hold/) | Compliance, Datenschutz und Legal Hold | 6,75 h (9 UE) | 2 | im Container ausgeführt |
| [12](12-nachbetrachtung-problemmanagement-und-bcdr/) | Nachbetrachtung, Problemmanagement und Notfallplanung (BCDR) | 6,75 h (9 UE) | 3 | im Container ausgeführt |

Summe: 108 Unterrichtseinheiten zu 45 Minuten (81 Stunden). Priorität 1 = Pflicht, 2 = Vertiefung, 3 = bei Zeit. 

## Weitere Dateien

- [lehrplan.md](lehrplan.md): der überarbeitete Lehrplan mit Lerneinheiten, Praxisaufgaben und Kontrollfragen.
- [werkzeuge-einrichten.md](werkzeuge-einrichten.md): Installation, Regeln, Aufräumen.
- [befehle-nicht-bestaetigt.md](befehle-nicht-bestaetigt.md) und [lehrplan-korrekturen.md](lehrplan-korrekturen.md).

## Aufbau eines Moduls

Ordner `NN-kurzname/` mit `README.md` und der Übung `NN.1-kurzname.md` (Hintergrund, Grundbegriffe, Aufgaben, Schritt für Schritt, Hinweise, Kontrollfragen, Musterlösung eingeklappt, Erweiterungen, Quellen).

## Hinweise

- Alle Namen, Adressen und Vorfälle sind erfunden (Beispielfirma, `example.com`, Dokumentationsbereiche `192.168.10.0/24`, `203.0.113.0/24`, `198.51.100.0/24`).
- Nichts wird gegen fremde Systeme gerichtet; Firewallregeln werden nur geprüft (`nft -c`), nicht geladen.
- Die Übungen schreiben nur in `~/ir-NN`; jede endet mit „Aufräumen“.
- Rechtliche Aussagen (Fristen, Meldepflichten) sind Allgemeinwissen und keine Rechtsberatung.

## Lizenz

- **Code** (Beispieldateien und Skripte): [MIT-Lizenz](LICENSE)
- **Texte**: [CC BY 4.0](LICENSE-DOCS.md)
- Dieses Repository steht in keiner Verbindung zu den Anbietern der genannten Werkzeugarten (SIEM, EDR, SOAR); Linux ist eine Marke von Linus Torvalds.

Autor: AnsibleArtisan4711
