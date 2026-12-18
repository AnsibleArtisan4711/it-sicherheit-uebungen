# Lehrplan: SIEM

| Eigenschaft | Details |
| :--- | :--- |
| **Zielgruppe** | Auszubildende und Quereinsteigende im IT-Betrieb oder SOC, die die Konzepte hinter einem SIEM verstehen und üben wollen. |
| **Vorkenntnisse** | Grundkenntnisse in Python und in der Linux-Kommandozeile. |
| **Gesamtumfang** | 12 Module, 108 UE (zu 45 Minuten; 81 Stunden) |
| **Fokus-Technologien** | Konzepte und Abläufe eines SIEM: Daten aufnehmen, normalisieren, erkennen, bearbeiten, automatisieren, betreiben. |
| **Thematische Abgrenzung (Out of Scope)** | Kein Produktkurs für ein bestimmtes SIEM; kein Ersatz für Incident Response (eigener Kurs) und für Netzwerk- oder Endpoint-Forensik. |

## A. Kursübersicht & Metadaten

### 1. Tabellarische Gesamtübersicht (Master-Tabelle)

| Modul-Nr. | Modultitel | Priorität (1/2/3) | Stunden (UE) |
|---|---|---|---|
| 1 | SIEM Grundlagen, Use Cases und Operating Model | 1 | 9 |
| 2 | Logquellen, Telemetrie und Data Onboarding | 1 | 9 |
| 3 | Normalisierung, Datenmodell und Enrichment | 1 | 9 |
| 4 | Detection Engineering I: Use-Case-Design und MITRE Mapping | 1 | 9 |
| 5 | Detection Engineering II: Korrelation, UEBA und Anomalien | 1 | 9 |
| 6 | Alerting, Triage und SOC Workflows | 1 | 9 |
| 7 | Threat Intelligence Integration | 1 | 9 |
| 8 | SIEM Plattformbetrieb: Architektur, Skalierung und Performance | 1 | 9 |
| 9 | SOAR/Automation und Response Orchestrierung | 1 | 9 |
| 10 | Cloud-, Identity- und Endpoint-Signale im SIEM | 1 | 9 |
| 11 | Security, Datenschutz, Compliance und Auditfähigkeit | 1 | 9 |
| 12 | Continual Improvement, Metriken, Red Teaming und BCDR | 3 | 9 |
| **Gesamt** | 12 Module | | **108** |

### 2. Quellen

Excel-Lehrplan „Lehrplan - SIEM.xlsx“; Allgemeinwissen zu SIEM, SOC und MITRE ATT&CK; keine Normen oder Produktdokumentationen.

### 3. Labor-Setup & Rahmenbedingungen

Eine Linux-Umgebung (Ubuntu 24.04) mit Python 3; kein SIEM-Produkt, keine Cloud-Konten.

## B. Detaillierter Modulaufbau

### Modul 1: SIEM Grundlagen, Use Cases und Operating Model
* **Priorität:** 1
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: event, Alert, Incident und Case unterscheiden.
  * Nach Abschluss dieses Moduls kann der Lernende: einen kleinen Ereignisstrom erzeugen und mit einer Regel Alerts bilden.
  * Nach Abschluss dieses Moduls kann der Lernende: use Cases nach Risiko und Wirkung priorisieren.
  * Nach Abschluss dieses Moduls kann der Lernende: einen Fall (Case) mit Zeitleiste und Servicezielen führen.
* **Voraussetzungen:** Grundkenntnisse in Python und in der Kommandozeile; Modul-Reihenfolge nicht erforderlich.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 1.1 | SIEM-Konzepte | 1 |
| 1.2 | Use-Case-first | 1 |
| 1.3 | SOC-Betriebsmodell | 1.5 |
| 1.4 | Daten und Evidence | 1 |
| 1.5 | Service Levels | 1 |
| 1.6 | Stakeholder | 1.5 |
| 1.7 | SIEM-Governance | 1 |
| 1.8 | Anti-Patterns | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Ereignisse erzeugen:** Erzeuge den Ereignisstrom und zähle nach Quelle und Ergebnis.
2. **Von Event zu Alert:** Wende eine Regel an und bilde einen Case.
3. **Use Cases priorisieren:** Berechne eine Rangfolge aus Risiko und Aufwand.
4. **Case führen:** Lege einen Case mit Zeitleiste an.
5. **Servicezeiten prüfen:** Prüfe einen Case gegen die SLAs.

Die ausgearbeitete Übung mit Schritten steht in `01-siem-grundlagen-use-cases-und-operating-model/01.1-siem-grundlagen-use-cases-und-operating-model.md`.

#### Kontrollfragen
1. Worin unterscheiden sich Alert und Incident?
2. Warum beginnt man mit Use Cases statt mit „alle Logs sammeln“?
3. Wozu dient eine Zeitleiste im Case?
4. Was sagt die Verletzung einer SLA aus?

---

### Modul 2: Logquellen, Telemetrie und Data Onboarding
* **Priorität:** 1
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: rohlogs mit regulären Ausdrücken parsen.
  * Nach Abschluss dieses Moduls kann der Lernende: zeitstempel verschiedener Zeitzonen auf UTC bringen und Zeitversatz erkennen.
  * Nach Abschluss dieses Moduls kann der Lernende: datenqualität (fehlende Felder, Verzögerung, Ausfall) prüfen.
  * Nach Abschluss dieses Moduls kann der Lernende: filter und Sampling gegen Sichtbarkeit abwägen.
* **Voraussetzungen:** Modul 01.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 2.1 | Quellenpriorisierung | 1 |
| 2.2 | Collection-Muster | 1 |
| 2.3 | Zeit und Normalzeit | 1.5 |
| 2.4 | Parsing | 1 |
| 2.5 | Onboarding-Ablauf | 1 |
| 2.6 | Sampling und Filter | 1.5 |
| 2.7 | Datenqualität | 1 |
| 2.8 | Fehlersuche Ingestion | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Syslog parsen:** Zerlege erfundene SSH-Zeilen.
2. **Zeitzonen:** Rechne Zeitstempel nach UTC und erkenne einen Zeitversatz.
3. **Parser prüfen:** Miss die Trefferquote und fehlende Felder.
4. **Datenqualität:** Erkenne eine schweigende Quelle.
5. **Filter abwägen:** Vergleiche Volumen und Sichtbarkeit.

Die ausgearbeitete Übung mit Schritten steht in `02-logquellen-telemetrie-und-data-onboarding/02.1-logquellen-telemetrie-und-data-onboarding.md`.

#### Kontrollfragen
1. Warum werden Zeitstempel auf UTC gebracht?
2. Was sagt eine Parser-Trefferquote von 83 % aus?
3. Wie erkennt man eine ausgefallene Quelle?
4. Welches Risiko birgt das Filtern?

---

### Modul 3: Normalisierung, Datenmodell und Enrichment
* **Priorität:** 1
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: rohfelder auf ein gemeinsames Schema abbilden.
  * Nach Abschluss dieses Moduls kann der Lernende: ereignisse mit Asset- und Standortdaten anreichern.
  * Nach Abschluss dieses Moduls kann der Lernende: benutzerkennungen verschiedener Systeme zu einer Entität zusammenführen.
  * Nach Abschluss dieses Moduls kann der Lernende: schema-Versionen prüfen und personenbezogene Felder maskieren.
* **Voraussetzungen:** Modul 02.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 3.1 | Common Schema | 1 |
| 3.2 | Normalisierung | 1 |
| 3.3 | Enrichment-Quellen | 1.5 |
| 3.4 | Entity Resolution | 1 |
| 3.5 | Correlation IDs | 1 |
| 3.6 | Data Contracts | 1.5 |
| 3.7 | PII-Maskierung | 1 |
| 3.8 | Enrichment-Fehlersuche | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Auf Schema abbilden:** Bilde zwei Quellen auf gemeinsame Felder ab.
2. **Anreichern:** Ergänze Asset- und Standortdaten.
3. **Entitäten zusammenführen:** Führe Kennungen zusammen.
4. **Schema prüfen:** Prüfe Ereignisse gegen die Vertragsversion.
5. **PII maskieren:** Maskiere IP-Adressen und Adressen.

Die ausgearbeitete Übung mit Schritten steht in `03-normalisierung-datenmodell-und-enrichment/03.1-normalisierung-datenmodell-und-enrichment.md`.

#### Kontrollfragen
1. Warum braucht man ein gemeinsames Schema?
2. Was ist Enrichment und welche Gefahr birgt veraltete Information?
3. Wann führt Entity Resolution zu Fehlern?
4. Warum ist ein Hash keine Anonymisierung?

---

### Modul 4: Detection Engineering I: Use-Case-Design und MITRE Mapping
* **Priorität:** 1
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: eine Use Case Card mit Pflichtfeldern formulieren und prüfen.
  * Nach Abschluss dieses Moduls kann der Lernende: eine Schwellenwert- und eine Sequenzregel umsetzen.
  * Nach Abschluss dieses Moduls kann der Lernende: regeln mit Testereignissen und Regressionstests absichern.
  * Nach Abschluss dieses Moduls kann der Lernende: regeln einer MITRE-ATT&CK-Abdeckungsmatrix zuordnen.
* **Voraussetzungen:** Module 01 bis 03.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 4.1 | Use Case Card | 1 |
| 4.2 | MITRE-Zuordnung | 1 |
| 4.3 | Detektionstypen | 1.5 |
| 4.4 | Regelentwurf | 1 |
| 4.5 | Kontextanforderungen | 1 |
| 4.6 | Testen | 1.5 |
| 4.7 | Reaktion | 1 |
| 4.8 | Definition of Done | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Use Case Card:** Prüfe eine Karte auf Pflichtfelder.
2. **Schwellenwertregel:** Wende die Brute-Force-Regel mit verschiedenen Schwellen an.
3. **Sequenzregel:** Erkenne „viele Fehlversuche, dann Erfolg“.
4. **Testen:** Lasse Testfälle laufen, auch nach einer Änderung.
5. **MITRE-Abdeckung:** Erstelle eine Abdeckungsmatrix.

Die ausgearbeitete Übung mit Schritten steht in `04-detection-engineering-i-use-case-design-und-mitre-mapping/04.1-detection-engineering-i-use-case-design-und-mitre-mapping.md`.

#### Kontrollfragen
1. Welche Felder gehören zu einer Use Case Card?
2. Wie unterscheidet sich eine Schwellenwert- von einer Sequenzregel?
3. Warum braucht man Regressionstests?
4. Was sagt die Abdeckungsmatrix nicht aus?

---

### Modul 5: Detection Engineering II: Korrelation, UEBA und Anomalien
* **Priorität:** 1
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: ereignisse nach Benutzer zu Sitzungen zusammenfassen.
  * Nach Abschluss dieses Moduls kann der Lernende: eine Baseline berechnen und Abweichungen bewerten.
  * Nach Abschluss dieses Moduls kann der Lernende: einen Risikowert aus Kontext bilden.
  * Nach Abschluss dieses Moduls kann der Lernende: alert-Stürme dämpfen und Schwellen mit Rückmeldungen justieren.
* **Voraussetzungen:** Module 01 bis 04.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 5.1 | Korrelation über Entitäten | 1 |
| 5.2 | Baselines | 1 |
| 5.3 | UEBA-Konzepte | 1.5 |
| 5.4 | Rauschminderung | 1 |
| 5.5 | FP/FN-Management | 1 |
| 5.6 | Risikobewertung | 1.5 |
| 5.7 | Fallen der Korrelation | 1 |
| 5.8 | Tuning-Reviews | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Sitzungen bilden:** Fasse Ereignisse eines Benutzers zu Sitzungen zusammen.
2. **Baseline:** Berechne z-Werte für die Tageszahlen.
3. **Risikowert:** Bilde einen Risikowert je Alert.
4. **Alert-Sturm dämpfen:** Dedupliziere und unterdrücke.
5. **Schwelle justieren:** Berechne Precision und Recall aus Rückmeldungen.

Die ausgearbeitete Übung mit Schritten steht in `05-detection-engineering-ii-korrelation-ueba-und-anomalien/05.1-detection-engineering-ii-korrelation-ueba-und-anomalien.md`.

#### Kontrollfragen
1. Wozu dient Sessionization?
2. Was bedeutet ein z-Wert von 3?
3. Wie verhindert man einen Alert-Sturm, ohne Angriffe zu verlieren?
4. Warum sinkt der Recall bei höherer Schwelle?

---

### Modul 6: Alerting, Triage und SOC Workflows
* **Priorität:** 1
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: alerts an Verantwortliche weiterleiten und Severity bestimmen.
  * Nach Abschluss dieses Moduls kann der Lernende: einen Case-Zustandsautomaten mit erlaubten Übergängen abbilden.
  * Nach Abschluss dieses Moduls kann der Lernende: ein Evidence Pack mit Prüfsummen erstellen.
  * Nach Abschluss dieses Moduls kann der Lernende: überlast in der Bearbeitung erkennen.
* **Voraussetzungen:** Module 01 bis 05.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 6.1 | Alert-Routing | 1 |
| 6.2 | Severity-Rahmen | 1 |
| 6.3 | Case Management | 1.5 |
| 6.4 | Triage-Runbooks | 1 |
| 6.5 | Swarming | 1 |
| 6.6 | Ticket-Anbindung | 1.5 |
| 6.7 | Schließkriterien | 1 |
| 6.8 | Triage-Fehlersuche | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Alerts weiterleiten:** Ordne Alerts Teams zu.
2. **Severity bestimmen:** Leite die Severity aus Kriterien ab.
3. **Case-Zustände:** Erlaube nur gültige Übergänge.
4. **Evidence Pack:** Erzeuge ein Pack mit Prüfsummen und prüfe es.
5. **Überlast erkennen:** Vergleiche Alert-Eingang und Kapazität.

Die ausgearbeitete Übung mit Schritten steht in `06-alerting-triage-und-soc-workflows/06.1-alerting-triage-und-soc-workflows.md`.

#### Kontrollfragen
1. Was passiert mit Alerts ohne Owner?
2. Warum sind Zustandsübergänge beschränkt?
3. Wozu dient ein Manifest mit Prüfsummen?
4. Was sind Gegenmaßnahmen gegen Alert Overload?

---

### Modul 7: Threat Intelligence Integration
* **Priorität:** 1
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: iOC-Feeds auf Qualität prüfen.
  * Nach Abschluss dieses Moduls kann der Lernende: ereignisse mit exakten, Netzbereichs- und Domänen-IOCs abgleichen.
  * Nach Abschluss dieses Moduls kann der Lernende: alterung (TTL) und Allowlists anwenden.
  * Nach Abschluss dieses Moduls kann der Lernende: ein einfaches STIX-ähnliches Austauschformat erzeugen.
* **Voraussetzungen:** Module 01 bis 06.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 7.1 | IOC und IOA | 1 |
| 7.2 | Feedbewertung | 1 |
| 7.3 | Matching-Strategien | 1.5 |
| 7.4 | Kontext-Anreicherung | 1 |
| 7.5 | Fehlalarme begrenzen | 1 |
| 7.6 | Operationalisierung | 1.5 |
| 7.7 | Austausch | 1 |
| 7.8 | Fehlersuche | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Feed prüfen:** Prüfe die Feed-Datei auf Fehler.
2. **Abgleich:** Gleiche Ereignisse mit den IOCs ab.
3. **Alterung:** Entferne abgelaufene Einträge.
4. **Fehlalarme:** Wende Allowlist und Confidence an.
5. **Austauschformat:** Exportiere ein STIX-ähnliches Objekt.

Die ausgearbeitete Übung mit Schritten steht in `07-threat-intelligence-integration/07.1-threat-intelligence-integration.md`.

#### Kontrollfragen
1. Worin unterscheiden sich IOC und IOA?
2. Warum braucht ein Feed eine TTL?
3. Wie geht man mit internen Adressen im Feed um?
4. Warum ist Blocken riskanter als Erkennen?

---

### Modul 8: SIEM Plattformbetrieb: Architektur, Skalierung und Performance
* **Priorität:** 1
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: eine Pipeline mit begrenzter Warteschlange und Rückstau nachbilden.
  * Nach Abschluss dieses Moduls kann der Lernende: retention und Kosten über Speicherstufen abschätzen.
  * Nach Abschluss dieses Moduls kann der Lernende: die Wirkung eines Index am Abfrageplan zeigen.
  * Nach Abschluss dieses Moduls kann der Lernende: pipeline-Überwachung (Verzögerung, Verlust) auslegen.
* **Voraussetzungen:** Module 01 bis 07.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 8.1 | SIEM-Architektur | 1 |
| 8.2 | Retention und Kosten | 1 |
| 8.3 | Leistungsgrundlagen | 1.5 |
| 8.4 | Hohe Kardinalität | 1 |
| 8.5 | Skalierung | 1 |
| 8.6 | Verfügbarkeit | 1.5 |
| 8.7 | Pipeline-Monitoring | 1 |
| 8.8 | Betriebs-Fehlersuche | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Rückstau:** Simuliere eine Lastspitze mit begrenzter Warteschlange.
2. **Kosten:** Rechne Retention und Kosten.
3. **Index:** Zeige den Abfrageplan mit und ohne Index.
4. **Kardinalität:** Zähle verschiedene Werte je Feld.
5. **Pipeline überwachen:** Löse einen Alarm bei Verlust und Verzögerung aus.

Die ausgearbeitete Übung mit Schritten steht in `08-siem-plattformbetrieb-architektur-skalierung-und-performance/08.1-siem-plattformbetrieb-architektur-skalierung-und-performance.md`.

#### Kontrollfragen
1. Was passiert, wenn die Warteschlange voll ist?
2. Wozu gibt es Speicherstufen?
3. Woran erkennt man, dass ein Index genutzt wird?
4. Was überwacht ein SIEM an sich selbst?

---

### Modul 9: SOAR/Automation und Response Orchestrierung
* **Priorität:** 1
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: ein Playbook idempotent gestalten.
  * Nach Abschluss dieses Moduls kann der Lernende: freigabeschritte (Human-in-the-loop) und Schutzlisten einbauen.
  * Nach Abschluss dieses Moduls kann der Lernende: fehlerbehandlung mit Wiederholung und Dead-Letter-Liste umsetzen.
  * Nach Abschluss dieses Moduls kann der Lernende: ein unveränderliches Protokoll mit Hash-Kette führen.
* **Voraussetzungen:** Module 01 bis 08.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 9.1 | SOAR-Grundlagen | 1 |
| 9.2 | Playbook-Entwurf | 1 |
| 9.3 | Freigabeschritte | 1.5 |
| 9.4 | Integrationen | 1 |
| 9.5 | Beweis-Automation | 1 |
| 9.6 | Fehlerbehandlung | 1.5 |
| 9.7 | Risiken der Automation | 1 |
| 9.8 | Fehlersuche | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Idempotenz:** Führe eine Aktion zweimal aus.
2. **Freigabe:** Lasse riskante Aktionen auf Freigabe warten.
3. **Fehlerbehandlung:** Wiederhole fehlgeschlagene Aufrufe und übergib den Rest.
4. **Schutz und Schleifen:** Verhindere Aktionen auf geschützte Konten und Endlosschleifen.
5. **Unveränderliches Protokoll:** Baue eine Hash-Kette und erkenne Manipulation.

Die ausgearbeitete Übung mit Schritten steht in `09-soar-automation-und-response-orchestrierung/09.1-soar-automation-und-response-orchestrierung.md`.

#### Kontrollfragen
1. Was bedeutet Idempotenz bei einem Playbook?
2. Welche Aktionen brauchen eine Freigabe?
3. Wann hilft ein Retry nicht?
4. Wie macht eine Hash-Kette Manipulation sichtbar?

---

### Modul 10: Cloud-, Identity- und Endpoint-Signale im SIEM
* **Priorität:** 1
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: unmögliche Reisen aus Anmeldeort und Zeit erkennen.
  * Nach Abschluss dieses Moduls kann der Lernende: postfachregeln und riskante App-Zustimmungen erkennen.
  * Nach Abschluss dieses Moduls kann der Lernende: ereignisse aus Identität, Endgerät und Cloud auf einer Zeitleiste verbinden.
  * Nach Abschluss dieses Moduls kann der Lernende: rechteausweitung und Datenlücken erkennen.
* **Voraussetzungen:** Module 01 bis 09.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 10.1 | Cloud-Verwaltungsebene | 1 |
| 10.2 | SaaS-Audit-Logs | 1 |
| 10.3 | Identitätssignale | 1.5 |
| 10.4 | Endpoint-Telemetrie | 1 |
| 10.5 | Quervergleich | 1 |
| 10.6 | Cloud-Use-Cases | 1.5 |
| 10.7 | Arbeitsplatz-Use-Cases | 1 |
| 10.8 | Fehlersuche | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Unmögliche Reise:** Berechne Entfernung und Geschwindigkeit zwischen zwei Anmeldungen.
2. **Postfachregeln und Zustimmungen:** Erkenne verdächtige Regeln und Zustimmungen.
3. **Zeitleiste:** Verbinde drei Quellen zu einer Zeitleiste.
4. **Rechteausweitung:** Erkenne Rollenänderungen nach auffälliger Anmeldung.
5. **Datenlücken:** Prüfe fehlende Felder und Aufbewahrung.

Die ausgearbeitete Übung mit Schritten steht in `10-cloud-identity-und-endpoint-signale-im-siem/10.1-cloud-identity-und-endpoint-signale-im-siem.md`.

#### Kontrollfragen
1. Warum erzeugt „unmögliche Reise“ Fehlalarme?
2. Welche Rechte machen eine App-Zustimmung riskant?
3. Wozu dient der Pivot Benutzer → Gerät → Cloud?
4. Was bedeutet eine zu kurze Aufbewahrung für Untersuchungen?

---

### Modul 11: Security, Datenschutz, Compliance und Auditfähigkeit
* **Priorität:** 1
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: rollen und Rechte im SIEM prüfen.
  * Nach Abschluss dieses Moduls kann der Lernende: zeigen, dass ein Hash keine Anonymisierung ist.
  * Nach Abschluss dieses Moduls kann der Lernende: ein Änderungsprotokoll mit Hash-Kette führen.
  * Nach Abschluss dieses Moduls kann der Lernende: aufbewahrung mit Legal Hold und Ausnahmen mit Ablaufdatum verwalten.
* **Voraussetzungen:** Module 01 bis 10.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 11.1 | RBAC und Segmentierung | 1 |
| 11.2 | PII und Datenschutz | 1 |
| 11.3 | Aufbewahrung/Legal Hold | 1.5 |
| 11.4 | Audit Trails | 1 |
| 11.5 | Funktionstrennung | 1 |
| 11.6 | Compliance-Berichte | 1.5 |
| 11.7 | Sichere Konfiguration | 1 |
| 11.8 | Governance-Reviews | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Rollen prüfen:** Prüfe, wer was darf.
2. **Hash umkehren:** Hashe Personalnummern und rate sie zurück.
3. **Änderungsprotokoll:** Führe ein Protokoll mit Hash-Kette.
4. **Aufbewahrung:** Lösche nach Frist, aber nicht bei Legal Hold.
5. **Ausnahmen prüfen:** Finde abgelaufene Ausnahmen.

Die ausgearbeitete Übung mit Schritten steht in `11-security-datenschutz-compliance-und-auditfaehigkeit/11.1-security-datenschutz-compliance-und-auditfaehigkeit.md`.

#### Kontrollfragen
1. Wozu trennt man Analyse- und Änderungsrechte?
2. Warum schützt ein einfacher Hash Personalnummern nicht?
3. Wofür steht ein Legal Hold?
4. Warum haben Ausnahmen ein Ablaufdatum?

---

### Modul 12: Continual Improvement, Metriken, Red Teaming und BCDR
* **Priorität:** 3
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: mTTD, MTTR und Fehlalarmquote berechnen.
  * Nach Abschluss dieses Moduls kann der Lernende: mit einer Purple-Team-Übung Erkennungslücken finden.
  * Nach Abschluss dieses Moduls kann der Lernende: sicherung und Wiederherstellung mit RTO und RPO prüfen.
  * Nach Abschluss dieses Moduls kann der Lernende: reifegrad und 90-Tage-Plan festhalten.
* **Voraussetzungen:** Module 01 bis 11.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 12.1 | Kennzahlen | 1 |
| 12.2 | Use-Case-Portfolio | 1 |
| 12.3 | Purple Teaming | 1.5 |
| 12.4 | Regression und QA | 1 |
| 12.5 | Schulung | 1 |
| 12.6 | Reifegradmodell | 1.5 |
| 12.7 | BCDR für das SIEM | 1 |
| 12.8 | Roadmap | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **MTTD und MTTR:** Berechne die Zeiten aus Cases.
2. **Fehlalarmquote und Abdeckung:** Berechne Kennzahlen aus der Triage.
3. **Purple-Team-Übung:** Simuliere Angriffe und prüfe die Erkennung.
4. **Sicherung und Wiederherstellung:** Sichere, lösche, stelle her und miss.
5. **Reifegrad und Plan:** Fasse Reifegrad und 90-Tage-Plan zusammen.

Die ausgearbeitete Übung mit Schritten steht in `12-continual-improvement-metriken-red-teaming-und-bcdr/12.1-continual-improvement-metriken-red-teaming-und-bcdr.md`.

#### Kontrollfragen
1. Warum nutzt man neben dem Mittelwert den Median?
2. Was zeigt eine Lücke in der Purple-Team-Übung?
3. Wie unterscheiden sich RPO und RTO?
4. Wozu dient ein 90-Tage-Plan?

---
