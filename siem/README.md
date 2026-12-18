# SIEM

Zwölf Module zu SIEM und Security Operations: Grundlagen und Betriebsmodell, Logquellen und Onboarding, Normalisierung und Enrichment, Detection Engineering (Regeln, Korrelation, UEBA), Alerting und Triage, Threat Intelligence, Plattformbetrieb, SOAR, Cloud-/Identity-/Endpoint-Signale, Datenschutz und Compliance, Kennzahlen und Resilienz. **Es gibt kein SIEM-Produkt:** die Übungen bilden die Abläufe mit kleinen Python-Skripten und erfundenen Ereignissen nach, damit die Konzepte nachvollziehbar werden. Zu jedem Modul gehört eine Übung mit Hintergrund, Grundbegriffen, Aufgaben und nummerierten Schritten.

> **Prüfstand, ehrlich:** **Die Python-Skripte wurden im Cloud-Container ausgeführt** (Ubuntu 24.04, Python 3.13): Parser, Normalisierung, Regeln, Korrelation, Baselines, Case-Zustände, Prüfsummen, IOC-Abgleich, Warteschlangen- und Indexmodell (SQLite), Playbook-Logik, Hash-Ketten, Sicherung und Wiederherstellung. **Nicht ausgeführt:** Microsoft Sentinel, Splunk, Elastic, Wazuh, Sigma-Werkzeuge, SOAR-Produkte, EDR, Cloud-Konsolen, STIX/TAXII-Werkzeuge und echte Threat-Intelligence-Feeds. Alle Ereignisse sind erfunden. Messwerte zur Abfragegeschwindigkeit sind bei den kleinen Datenmengen nicht aussagekräftig; der Abfrageplan dient als Beleg. Die Übungen wurden mit keinem Lernenden erprobt und nicht von einer Fachperson durchgesehen. Offene Punkte: [befehle-nicht-bestaetigt.md](befehle-nicht-bestaetigt.md) und [lehrplan-korrekturen.md](lehrplan-korrekturen.md).

## Umgebung

Eine Linux-Umgebung (Ubuntu 24.04 in VM oder WSL) mit Python 3.11 oder neuer, `tar`, `sha256sum` und `git`; keine Administratorrechte nötig. Einrichtung: [werkzeuge-einrichten.md](werkzeuge-einrichten.md).

## Module

| Nr. | Thema | Dauer | Prio | Prüfstand |
|---|---|---|---|---|
| [01](01-siem-grundlagen-use-cases-und-operating-model/) | SIEM Grundlagen, Use Cases und Operating Model | 6,75 h (9 UE) | 1 | Python-Skripte im Container ausgeführt |
| [02](02-logquellen-telemetrie-und-data-onboarding/) | Logquellen, Telemetrie und Data Onboarding | 6,75 h (9 UE) | 1 | Python-Skripte im Container ausgeführt |
| [03](03-normalisierung-datenmodell-und-enrichment/) | Normalisierung, Datenmodell und Enrichment | 6,75 h (9 UE) | 1 | Python-Skripte im Container ausgeführt |
| [04](04-detection-engineering-i-use-case-design-und-mitre-mapping/) | Detection Engineering I: Use-Case-Design und MITRE Mapping | 6,75 h (9 UE) | 1 | Python-Skripte im Container ausgeführt |
| [05](05-detection-engineering-ii-korrelation-ueba-und-anomalien/) | Detection Engineering II: Korrelation, UEBA und Anomalien | 6,75 h (9 UE) | 1 | Modelle im Container; Baseline erfunden |
| [06](06-alerting-triage-und-soc-workflows/) | Alerting, Triage und SOC Workflows | 6,75 h (9 UE) | 1 | Modelle und Prüfsummen im Container |
| [07](07-threat-intelligence-integration/) | Threat Intelligence Integration | 6,75 h (9 UE) | 1 | Abgleich im Container; Feeds erfunden |
| [08](08-siem-plattformbetrieb-architektur-skalierung-und-performance/) | SIEM Plattformbetrieb: Architektur, Skalierung und Performance | 6,75 h (9 UE) | 1 | Modelle und SQLite im Container; kein Produkt |
| [09](09-soar-automation-und-response-orchestrierung/) | SOAR/Automation und Response Orchestrierung | 6,75 h (9 UE) | 1 | Playbook-Logik im Container; kein SOAR |
| [10](10-cloud-identity-und-endpoint-signale-im-siem/) | Cloud-, Identity- und Endpoint-Signale im SIEM | 6,75 h (9 UE) | 1 | Modelle im Container; kein Cloud-Konto, kein EDR |
| [11](11-security-datenschutz-compliance-und-auditfaehigkeit/) | Security, Datenschutz, Compliance und Auditfähigkeit | 6,75 h (9 UE) | 1 | Modelle im Container; keine Rechtsberatung |
| [12](12-continual-improvement-metriken-red-teaming-und-bcdr/) | Continual Improvement, Metriken, Red Teaming und BCDR | 6,75 h (9 UE) | 3 | Modelle, Sicherung und Wiederherstellung im Container |

Summe: 108 Unterrichtseinheiten zu 45 Minuten (81 Stunden). Priorität 1 = Pflicht, 2 = Vertiefung, 3 = bei Zeit. 

## Weitere Dateien

- [lehrplan.md](lehrplan.md): der überarbeitete Lehrplan mit zwölf Modulen.
- [werkzeuge-einrichten.md](werkzeuge-einrichten.md): Voraussetzungen, Regeln, Aufräumen.
- [befehle-nicht-bestaetigt.md](befehle-nicht-bestaetigt.md) und [lehrplan-korrekturen.md](lehrplan-korrekturen.md).

## Aufbau eines Moduls

Ordner `NN-kurzname/` mit `README.md` und der Übung `NN.1-kurzname.md` (Hintergrund, Grundbegriffe, Aufgaben, Schritt für Schritt, Hinweise, Kontrollfragen, Musterlösung eingeklappt, Erweiterungen, Quellen).

## Hinweise

- Alle Ereignisse, Benutzer, Adressen und Feeds sind erfunden (`example.com`, Dokumentationsbereiche, `bad.test`).
- Jede Übung legt einen Ordner unter `/tmp/sm-NN` an und räumt ihn am Ende auf.
- Die Skripte bilden die Abläufe nur nach; sie ersetzen kein SIEM-Produkt und keine Sigma-/KQL-/SPL-Regeln.
- Keine Befehle gegen fremde Systeme; es wird nichts gesperrt oder isoliert.

## Lizenz

- **Code** (Beispieldateien und Skripte): [MIT-Lizenz](LICENSE)
- **Texte**: [CC BY 4.0](LICENSE-DOCS.md)
- Microsoft Sentinel, Splunk, Elastic, Wazuh, MITRE ATT&CK, STIX und weitere genannte Produkte sind Marken oder Produkte ihrer jeweiligen Inhaber. Dieses Repository steht in keiner Verbindung zu ihnen.

Autor: AnsibleArtisan4711
