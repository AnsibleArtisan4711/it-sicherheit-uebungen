# Lehrplan: Incident Response

| Eigenschaft | Details |
| :--- | :--- |
| **Zielgruppe** | Systemadministratoren, Mitarbeitende im IT-Support und Einsteiger im Security Operations Center (Raum Österreich/EU) |
| **Vorkenntnisse** | IT-Grundlagen, Netzwerk- und Betriebssystemgrundlagen, Grundkenntnisse in Python oder Skripten; keine IR-Erfahrung |
| **Gesamtumfang** | 12 Module, 108 UE (zu 45 Minuten; 81 Stunden) |
| **Fokus-Technologien** | IR-Lebenszyklus, Playbooks, Protokollauswertung, Eindämmung, Forensik-Grundlagen, Kommunikation, SIEM/EDR/SOAR-Konzepte, Cloud-Identität, Datenschutz, Nachbetrachtung |
| **Thematische Abgrenzung (Out of Scope)** | Kein Malware-Analyse-Kurs, keine tiefe Speicher- und Datenträgerforensik, kein Produkttraining für ein bestimmtes SIEM oder EDR, keine Rechtsberatung. Es wird kein fremdes System untersucht. |

## A. Kursübersicht & Metadaten

### 1. Tabellarische Gesamtübersicht (Master-Tabelle)

| Modul-Nr. | Modultitel | Priorität (1/2/3) | Stunden (UE) |
|---|---|---|---|
| 1 | Grundlagen: Incident Response, Begriffe und IR-Lifecycle | 1 | 9 |
| 2 | IR-Vorbereitung: Playbooks, Assets, Kontakte und Bereitschaft | 1 | 9 |
| 3 | Erkennung und Aufnahme: Alarme, Triage-Eingang und Fallbearbeitung | 1 | 9 |
| 4 | Triage und Eingrenzung: Auswirkung, Umfang, Priorität und Hypothesen | 1 | 9 |
| 5 | Eindämmung: Strategien, Abwägungen und Wirksamkeitsprüfung | 1 | 9 |
| 6 | Beseitigung und Wiederherstellung | 1 | 9 |
| 7 | Forensik-Grundlagen und Beweissicherung | 2 | 9 |
| 8 | Kommunikation, Beteiligte und Krisenmanagement | 1 | 9 |
| 9 | Werkzeuge: SIEM, EDR, SOAR und Fallverwaltung | 2 | 9 |
| 10 | Cloud, Identität und moderner Arbeitsplatz | 1 | 9 |
| 11 | Compliance, Datenschutz und Legal Hold | 2 | 9 |
| 12 | Nachbetrachtung, Problemmanagement und Notfallplanung (BCDR) | 3 | 9 |
| **Gesamt** | 12 Module | | **108** |

### 2. Quellen

**Verwendet:** die Excel-Vorlage „Lehrplan - Incident Response.xlsx“ (Modul- und Detail-Blatt, Stand: 18.12.2026). **Nicht gelesen:** NIST SP 800-61, SANS-Handbuch, ISO/IEC 27035, DSGVO-Text. Phasenmodell, Begriffe und Fristen sind Allgemeinwissen; sie wurden nicht seitenweise geprüft. Alle Skripte und Ausgaben stammen aus Läufen im Container.

### 3. Labor-Setup & Rahmenbedingungen

Eine Linux-Umgebung (Ubuntu 24.04 in VM oder WSL) mit Python 3, `jq`, `nftables` und einem Editor. Ein privater Hyper-V-Switch ist nicht nötig; es wird nichts vernetzt. Nur erfundene Daten.

## B. Detaillierter Modulaufbau

### Modul 1: Grundlagen: Incident Response, Begriffe und IR-Lifecycle
* **Priorität:** 1
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: event, Incident und Problem abgrenzen und Ereignisse nach Auswirkung und Wahrscheinlichkeit bewerten.
  * Nach Abschluss dieses Moduls kann der Lernende: eine RACI-Tabelle auf Eindeutigkeit prüfen (genau ein Verantwortlicher je Aufgabe).
  * Nach Abschluss dieses Moduls kann der Lernende: die Abschlussbedingungen eines Falles (Definition of Done) prüfbar machen.
  * Nach Abschluss dieses Moduls kann der Lernende: das Anti-Muster „Maßnahme ohne Nachprüfung“ im Entscheidungsprotokoll finden.
* **Voraussetzungen:** Grundkenntnisse in Netzwerk und Betriebssystemen; Python 3 (Standardbibliothek). Kein Vorwissen zu Incident Response.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 1.1 | IR-Begriffe: Ereignis, Vorfall, Problem, IOC, IOA | 1 |
| 1.2 | IR-Lifecycle: Phasen und Ergebnisse, Definition of Done | 1 |
| 1.3 | Rollen und Verantwortlichkeiten, RACI, Eskalation | 1.5 |
| 1.4 | Severity und Priorisierung: Auswirkung mal Wahrscheinlichkeit | 1 |
| 1.5 | IR-Artefakte: Fallakte, Zeitleiste, Beweispaket, Entscheidungsprotokoll | 1 |
| 1.6 | Sichere Arbeitsweise: Need-to-know, Least Privilege, keine Geheimnisse im Chat | 1.5 |
| 1.7 | IR-Anti-Muster: Ad-hoc ohne Dokumentation, Eindämmung ohne Nachprüfung | 1 |
| 1.8 | Startpaket: Kanal-Vorlage, Kontaktliste, Notfallzugänge | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Ereignisse bewerten:** Klassifiziere acht erfundene Ereignisse als Ereignis oder Vorfall und berechne die Schwere.
2. **RACI prüfen:** Prüfe eine RACI-Tabelle auf genau ein A je Aufgabe und mindestens ein R.
3. **Fall abschließen:** Prüfe, ob ein Fall die Abschlussbedingungen erfüllt.
4. **Nachprüfung:** Finde Maßnahmen im Entscheidungsprotokoll, die nicht nachgeprüft wurden.

Die ausgearbeitete Übung mit Schritten steht in `01-grundlagen-begriffe-und-lifecycle/01.1-grundlagen-begriffe-und-lifecycle.md`.

#### Kontrollfragen
1. Wodurch unterscheidet sich ein Ereignis von einem Vorfall?
2. Warum muss in einer RACI-Tabelle genau ein A je Aufgabe stehen?
3. Welche Ergebnisse braucht ein Fall mindestens, bevor er geschlossen wird?
4. Warum gehört zu jeder Eindämmungsmaßnahme ein Prüfeintrag?

---

### Modul 2: IR-Vorbereitung: Playbooks, Assets, Kontakte und Bereitschaft
* **Priorität:** 1
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: playbooks mit einer einheitlichen Vorlage und Pflichtfeldern auf Vollständigkeit prüfen.
  * Nach Abschluss dieses Moduls kann der Lernende: aus einer Asset-Liste den Wirkungsbereich (Blast Radius) eines betroffenen Servers ableiten.
  * Nach Abschluss dieses Moduls kann der Lernende: logquellen auf Zeitabweichung und Lücken prüfen.
  * Nach Abschluss dieses Moduls kann der Lernende: beweisdateien nach einem festen Namensschema ablegen und mit Prüfsummen sichern.
* **Voraussetzungen:** Modul 01; Python 3, `sha256sum`.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 2.1 | Playbook-Katalog: Top-10-Szenarien, einheitliche Vorlagen und Gates | 1 |
| 2.2 | Bereitschaft und Eskalation: Erreichbarkeit, Schichtplan, Zeit- und Fachstufen | 1 |
| 2.3 | Asset-Kontext: CMDB, Abhängigkeiten, Wirkungsbereich, Verantwortliche | 1.5 |
| 2.4 | Logging-Bereitschaft: kritische Quellen, Zeitabgleich (NTP) | 1.5 |
| 2.5 | Zugriffswege: Break-glass, PAM/PIM, Forensik-Konten, Aufgabentrennung | 1 |
| 2.6 | Kommunikationsvorlagen: Statusmeldungen, Kundeninformation, zentrale Wahrheitsquelle | 1 |
| 2.7 | Übungen: Planspiel (Tabletop), technische Drills, Nachbesprechung | 1 |
| 2.8 | Beweisstandards: Namensschema, Ablage, Aufbewahrung, Hashes | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Playbook-Vorlage prüfen:** Prüfe drei Playbooks auf die Pflichtfelder.
2. **Wirkungsbereich:** Bestimme alle Dienste, die von `db01` abhängen.
3. **Zeitabweichung:** Berechne die Abweichung der Quellen gegenüber der Referenz.
4. **Beweise sichern:** Lege Beweisdateien mit Namensschema und Hashliste an und weise eine Änderung nach.

Die ausgearbeitete Übung mit Schritten steht in `02-vorbereitung-playbooks-assets-und-kontakte/02.1-vorbereitung-playbooks-assets-und-kontakte.md`.

#### Kontrollfragen
1. Welche Pflichtfelder braucht ein Playbook?
2. Wie wird der Wirkungsbereich eines Servers bestimmt?
3. Warum verfälscht Clock Skew eine Zeitleiste?
4. Wozu dient die Hashliste, und wo sollte sie liegen?

---

### Modul 3: Erkennung und Aufnahme: Alarme, Triage-Eingang und Fallbearbeitung
* **Priorität:** 1
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: aus einem Anmeldeprotokoll mit einer Regel Alarme erzeugen.
  * Nach Abschluss dieses Moduls kann der Lernende: doppelte Alarme zusammenfassen und die Schwere setzen.
  * Nach Abschluss dieses Moduls kann der Lernende: ein Aufnahmeformular auf Pflichtfelder prüfen.
  * Nach Abschluss dieses Moduls kann der Lernende: alarme mit Kontext (Konto, Gerät, Bedrohungsliste) anreichern und eine Alarmflut erkennen.
* **Voraussetzungen:** Module 01 und 02.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 3.1 | Erkennungsquellen: SIEM, EDR, Cloud-Protokolle, Netzerkennung, Meldungen | 1 |
| 3.2 | Alarmqualität: Deduplizierung, Korrelation, Schwere, False Positives | 1 |
| 3.3 | Aufnahmeprozess: einheitlicher Kanal, Fristen, Mindestangaben | 1.5 |
| 3.4 | Fallverwaltung: Zustände, Abläufe, Verknüpfung mit Konten und Geräten | 1 |
| 3.5 | Triage-Regeln: schnelle Einstufung, erste Eindämmungskandidaten | 1 |
| 3.6 | Kontextanreicherung: Bedrohungsinformationen, Identität und Gerät | 1.5 |
| 3.7 | Eskalation: wann an IR-Leitung oder zweite Stufe, Major-Incident-Auslöser | 1 |
| 3.8 | Fehlerbilder der Aufnahme: Alarmflut, fehlender Kontext, Datenlücken | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Regel:** Finde Adressen mit mindestens drei Fehlanmeldungen und nenne, ob danach eine Anmeldung gelang.
2. **Aufnahme:** Prüfe drei Meldungen auf Mindestangaben.
3. **Anreicherung:** Reichere die Alarme mit einer Bedrohungsliste und Kontodaten an.
4. **Alarmflut:** Zähle Alarme je Minute und markiere eine Flut.

Die ausgearbeitete Übung mit Schritten steht in `03-erkennung-und-aufnahme/03.1-erkennung-und-aufnahme.md`.

#### Kontrollfragen
1. Warum sind viele False Positives gefährlich?
2. Welche Mindestangaben braucht eine Meldung?
3. Was bringt die Anreicherung eines Alarms?
4. Woran erkennt man eine Alarmflut, und was tut man?

---

### Modul 4: Triage und Eingrenzung: Auswirkung, Umfang, Priorität und Hypothesen
* **Priorität:** 1
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: eine Zeitleiste aus mehreren Quellen mit unterschiedlichem Zeitformat zusammenführen.
  * Nach Abschluss dieses Moduls kann der Lernende: hypothesen als prüfbare Aussagen formulieren und gegen Daten testen.
  * Nach Abschluss dieses Moduls kann der Lernende: den Umfang (betroffene Konten und Systeme) aus Protokollen bestimmen.
  * Nach Abschluss dieses Moduls kann der Lernende: die Ausstiegskriterien der Eingrenzungsphase prüfen.
* **Voraussetzungen:** Module 01 bis 03.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 4.1 | Eingrenzungsfragen: was, seit wann, welche Daten und Dienste | 1 |
| 4.2 | Hypothesen: prüfbare Aussagen, Priorisierung | 1 |
| 4.3 | Beweise sammeln: Protokolle, Ablaufspuren, Endgeräteartefakte, Zeitstempel | 1.5 |
| 4.4 | Klassifikation: Kontoübernahme, Schadsoftware, Datenabfluss, Verfügbarkeit | 1 |
| 4.5 | Auswirkungsanalyse: Dienststufen, Kundenwirkung, Wirkungsbereich | 1 |
| 4.6 | Zeitleiste bauen: Abfolge rekonstruieren, Zeitversatz erkennen | 1.5 |
| 4.7 | Sicherheitsentscheidungen: zuerst lesend, Änderungen dokumentieren | 1 |
| 4.8 | Ausstiegskriterien der Eingrenzung: Umfang stabil, Eindämmungsplan | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Zeitleiste:** Führe drei Quellen zu einer Zeitleiste in UTC zusammen.
2. **Hypothesen:** Prüfe drei Hypothesen gegen die Zeitleiste.
3. **Umfang:** Bestimme betroffene Konten und Systeme.
4. **Ausstieg:** Prüfe, ob der Umfang stabil ist.

Die ausgearbeitete Übung mit Schritten steht in `04-triage-und-eingrenzung/04.1-triage-und-eingrenzung.md`.

#### Kontrollfragen
1. Warum werden alle Quellen auf UTC gebracht?
2. Was macht eine Hypothese prüfbar?
3. Woran erkennt man einen stabilen Umfang?
4. Warum arbeitet man in der Eingrenzung zuerst nur lesend?

---

### Modul 5: Eindämmung: Strategien, Abwägungen und Wirksamkeitsprüfung
* **Priorität:** 1
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: kurzfristige Eindämmungsmaßnahmen (Adresse sperren, Konto sperren) vorbereiten und prüfen.
  * Nach Abschluss dieses Moduls kann der Lernende: eine Firewallregel mit `nft -c` auf Syntax prüfen, ohne sie zu aktivieren.
  * Nach Abschluss dieses Moduls kann der Lernende: die Wirksamkeit einer Maßnahme anhand neuer Protokolldaten nachweisen.
  * Nach Abschluss dieses Moduls kann der Lernende: einen Umgehungsversuch des Angreifers erkennen.
* **Voraussetzungen:** Module 01 bis 04; `nft` (nftables), Python 3. Die Regeln werden **nur geprüft** (`nft -c`), nicht aktiviert.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 5.1 | Eindämmungsziele: Schaden begrenzen, Ausbreitung stoppen, Beweise sichern | 1 |
| 5.2 | Kurzfristige Maßnahmen: Konto sperren, Adresse sperren, Host isolieren, Sitzungen beenden | 1 |
| 5.3 | Langfristige Maßnahmen: Segmentierung, Härtung, Richtlinien | 1.5 |
| 5.4 | Abwägungen: Betrieb gegen Sicherheit, dokumentierte Risikoakzeptanz | 1 |
| 5.5 | Änderungskoordination: Notfalländerung, Schnittstelle zum Änderungsbeirat | 1 |
| 5.6 | Kommunikation während der Eindämmung: War-Room, Beteiligte | 1.5 |
| 5.7 | Wirksamkeitsprüfung: neue Daten, Erkennungsregeln | 1 |
| 5.8 | Fehlerbilder: Betrieb gestört, Umgehung durch den Angreifer | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Sperrregel:** Erzeuge eine nftables-Regel für `203.0.113.50` und prüfe sie.
2. **Konto sperren:** Sperre ein Konto in einer Übungs-Benutzerdatei und dokumentiere die Maßnahme.
3. **Wirksamkeit:** Prüfe mit neuen Protokollzeilen, ob die Sperre wirkt.
4. **Umgehung:** Erkenne den Wechsel auf eine zweite Adresse.

Die ausgearbeitete Übung mit Schritten steht in `05-eindaemmung/05.1-eindaemmung.md`.

#### Kontrollfragen
1. Welche kurzfristigen Maßnahmen gibt es?
2. Was bedeutet `nft -c`, und warum ist es hier nützlich?
3. Woran erkennt man, dass eine Eindämmung wirkt?
4. Welche Folgen kann eine Eindämmung für den Betrieb haben?

---

### Modul 6: Beseitigung und Wiederherstellung
* **Priorität:** 1
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: persistenzmechanismen (Cron, Autostart, SSH-Schlüssel) in einem Übungsabbild finden.
  * Nach Abschluss dieses Moduls kann der Lernende: eine Datensicherung gegen eine Liste bekannter guter Hashes und gegen den Kompromittierungszeitpunkt prüfen.
  * Nach Abschluss dieses Moduls kann der Lernende: eine Wiederinbetriebnahme in Stufen planen und Gesundheitsprüfungen ausführen.
  * Nach Abschluss dieses Moduls kann der Lernende: wiederinfektion durch kompromittierte Sicherungen erkennen.
* **Voraussetzungen:** Module 01 bis 05.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 6.1 | Ursache finden: Persistenzmechanismen, Initial Access | 1 |
| 6.2 | Beseitigungsaufgaben: Schadsoftware, Hintertüren, Konten | 1 |
| 6.3 | Patchen und Härten: Schwachstellen, Konfigurationsabweichungen | 1.5 |
| 6.4 | Wiederherstellungsplan: Sicherung, Bereinigen oder Neuaufbau | 1 |
| 6.5 | Validierung: Gesundheitsprüfungen, keine IOC/IOA mehr | 1 |
| 6.6 | Wiedereinführung: Stufen, Kanarienvogel, Überwachung | 1.5 |
| 6.7 | Wiederholungsvermeidung: Erkennungsregeln, Wissensdatenbank, Handbücher | 1 |
| 6.8 | Fehlerbilder: Wiederinfektion, kompromittierte Sicherungen | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Persistenz suchen:** Suche im Abbild nach Cron-Einträgen, SSH-Schlüsseln und Diensten, die nicht auf der Soll-Liste stehen.
2. **Sicherung prüfen:** Prüfe zwei Sicherungen gegen den Kompromittierungszeitpunkt und die Hashliste.
3. **Stufenplan:** Führe eine Wiederinbetriebnahme in Stufen mit Gesundheitsprüfung aus.
4. **Wiederinfektion:** Finde eine Sicherung, die wieder Schadcode enthält.

Die ausgearbeitete Übung mit Schritten steht in `06-beseitigung-und-wiederherstellung/06.1-beseitigung-und-wiederherstellung.md`.

#### Kontrollfragen
1. Welche Persistenzorte prüft man auf einem Linux-Server?
2. Wann baut man ein System neu auf, statt es zu bereinigen?
3. Welche zwei Bedingungen muss eine Sicherung erfüllen?
4. Wozu dient ein Kanarienvogel-System?

---

### Modul 7: Forensik-Grundlagen und Beweissicherung
* **Priorität:** 2
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: eine Beweisübergabe (Chain of Custody) lückenlos protokollieren und prüfen.
  * Nach Abschluss dieses Moduls kann der Lernende: flüchtige Daten vor persistenten sichern (Reihenfolge der Flüchtigkeit).
  * Nach Abschluss dieses Moduls kann der Lernende: aus Dateizeitstempeln eine Zeitleiste von Datenträgerartefakten bilden.
  * Nach Abschluss dieses Moduls kann der Lernende: cloud-Auditprotokolle (JSON) auswerten.
  * Nach Abschluss dieses Moduls kann der Lernende: beweise unveränderlich ablegen (`chattr +i`).
* **Voraussetzungen:** Module 01 bis 06; `chattr` (e2fsprogs), `find`, Python 3.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 7.1 | Forensische Bereitschaft: benötigte Artefakte, Protokollierung | 1 |
| 7.2 | Beweiskette: Zugriffe, Hashes | 1 |
| 7.3 | Flüchtige Daten: Arbeitsspeicher-Grundlagen, Reihenfolge | 1.5 |
| 7.4 | Datenträgerartefakte: Abbilder, Zeitstempel, Persistenz | 1 |
| 7.5 | Cloud-Artefakte: Auditprotokolle, API-Aufrufe, Exportgrenzen | 1 |
| 7.6 | Beweisablage: unveränderlich, Zugriffskontrolle, Aufbewahrung | 1.5 |
| 7.7 | Forensik-Werkzeuge: Kits, sichere Arbeitsplätze, Dokumentation | 1 |
| 7.8 | Fehlersuche: fehlende Protokolle, Zeitversatz, Lücken | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Beweiskette:** Führe ein Übergabeprotokoll mit Hashes und prüfe es.
2. **Flüchtigkeit:** Sortiere Beweisarten nach der Reihenfolge der Sicherung.
3. **Zeitstempel:** Bilde aus Dateizeitstempeln eine Zeitleiste.
4. **Cloud-Audit:** Werte ein JSON-Auditprotokoll aus.
5. **Unveränderlich:** Lege Beweise mit `chattr +i` ab.

Die ausgearbeitete Übung mit Schritten steht in `07-forensik-und-beweissicherung/07.1-forensik-und-beweissicherung.md`.

#### Kontrollfragen
1. Warum ist die Beweiskette lückenlos zu führen?
2. Was sichert man zuerst und warum?
3. Was kann durch bloßes Lesen einer Datei verändert werden?
4. Wie schützt man Beweise vor Änderung?

---

### Modul 8: Kommunikation, Beteiligte und Krisenmanagement
* **Priorität:** 1
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: eine Beteiligtenliste mit Informationsbedarf und Takt anlegen.
  * Nach Abschluss dieses Moduls kann der Lernende: statusmeldungen aus einer Vorlage erzeugen und auf unzulässige Inhalte (Kennwörter, Adressen, personenbezogene Daten) prüfen.
  * Nach Abschluss dieses Moduls kann der Lernende: entscheidungsprotokoll und Maßnahmenverfolgung im War-Room führen.
  * Nach Abschluss dieses Moduls kann der Lernende: fristen für Meldungen konzeptionell berechnen.
* **Voraussetzungen:** Module 01 bis 07.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 8.1 | Beteiligtenkarte: Fachbereiche, Recht, Öffentlichkeitsarbeit, Lieferanten | 1 |
| 8.2 | Kommunikationstakt: regelmäßige Meldungen, zentrale Wahrheitsquelle | 1 |
| 8.3 | War-Room-Betrieb: Rollen, Tagesordnung, Entscheidungsprotokoll, Maßnahmenverfolgung | 1.5 |
| 8.4 | Kundenkommunikation: was und was nicht, Erwartungsmanagement | 1 |
| 8.5 | Managementberichte: Zusammenfassung, Risiken, Optionen | 1 |
| 8.6 | Lieferantenkoordination: Supportwege, Eskalation, Verträge | 1.5 |
| 8.7 | Meldungen (konzeptionell): Anforderungen einordnen, Freigabe durch Recht | 1 |
| 8.8 | Kommunikations-Anti-Muster: zu früh sprechen, Datenschutzverletzungen | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Beteiligtenliste:** Lege eine Beteiligtenliste an und prüfe, ob jeder Beteiligte einen Takt hat.
2. **Statusmeldung:** Erzeuge eine Statusmeldung aus einer Vorlage und prüfe sie auf unzulässige Inhalte.
3. **War-Room:** Führe Entscheidungs- und Maßnahmenliste und finde überfällige Maßnahmen.
4. **Frist:** Berechne eine Meldefrist ab Kenntnis.

Die ausgearbeitete Übung mit Schritten steht in `08-kommunikation-und-krisenmanagement/08.1-kommunikation-und-krisenmanagement.md`.

#### Kontrollfragen
1. Welche Beteiligten gibt es, und wie unterscheidet sich ihr Informationsbedarf?
2. Was gehört in eine Statusmeldung, und was nicht?
3. Wozu dient das Entscheidungsprotokoll?
4. Wer klärt Meldepflichten, und warum rechnet man die Frist ab Kenntnis?

---

### Modul 9: Werkzeuge: SIEM, EDR, SOAR und Fallverwaltung
* **Priorität:** 2
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: eine Erkennungsregel mit Testfällen prüfen (Regressionstest).
  * Nach Abschluss dieses Moduls kann der Lernende: verschiedene Protokollformate normalisieren und Datenlücken erkennen.
  * Nach Abschluss dieses Moduls kann der Lernende: einen Automatisierungsablauf (Playbook) mit Freigabe und Schutzgeländer ausführen.
  * Nach Abschluss dieses Moduls kann der Lernende: risiken der Automatisierung (falsche Eindämmung, Regelschleife) erkennen.
* **Voraussetzungen:** Module 01 bis 08.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 9.1 | SIEM-Anwendungsfall-Lebenszyklus: Regel, Alarm, Tuning, Regressionstest | 1 |
| 9.2 | EDR-Betrieb: Telemetrie, Eindämmungsaktionen | 1 |
| 9.3 | SOAR-Playbooks: Schritte, Freigaben, Schutzgeländer | 1.5 |
| 9.4 | Fallverwaltung: Zustände, Aufgaben, Fristen, Beweisverknüpfung | 1 |
| 9.5 | Bedrohungsinformationen: IOC-Feeds, Anreicherung | 1 |
| 9.6 | Datenqualität: Parsing, Normalisierung, Zeitabgleich, fehlende Daten | 1.5 |
| 9.7 | Automatisierungsrisiken: falsche Eindämmung, Regelschleifen | 1 |
| 9.8 | Fehlersuche im Werkzeug: Berechtigungen, Connectors | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Regel testen:** Prüfe eine Regel gegen positive und negative Testfälle.
2. **Normalisieren:** Bringe drei Formate in ein Schema und melde fehlende Felder.
3. **Playbook:** Führe einen SOAR-ähnlichen Ablauf mit Freigabe und Schutzgeländer aus.
4. **Risiken:** Begrenze eine Regelschleife mit einer Ratenbegrenzung.
5. **Fehlersuche:** Erkenne einen Fehler im Anschluss (Connector).

Die ausgearbeitete Übung mit Schritten steht in `09-werkzeuge-siem-edr-soar/09.1-werkzeuge-siem-edr-soar.md`.

#### Kontrollfragen
1. Was ist der Lebenszyklus einer SIEM-Regel?
2. Warum ist Normalisierung nötig?
3. Wozu dienen Freigaben und Ausnahmelisten in einem Playbook?
4. Wie erkennt man den Unterschied zwischen fehlender Berechtigung und nicht erreichbarem Dienst?

---

### Modul 10: Cloud, Identität und moderner Arbeitsplatz
* **Priorität:** 1
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: ein Token (JWT) lesen und Gültigkeit, Aussteller und Ablauf prüfen.
  * Nach Abschluss dieses Moduls kann der Lernende: eine Zugriffsentscheidung (Conditional Access) als Regelwerk nachbilden.
  * Nach Abschluss dieses Moduls kann der Lernende: einräumen von App-Berechtigungen und Postfachregeln in Auditdaten erkennen.
  * Nach Abschluss dieses Moduls kann der Lernende: schlüsselalter prüfen und eine Rotation planen.
* **Voraussetzungen:** Module 01 bis 09.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 10.1 | Identitätsvorfälle: SSO/OIDC-Token, MFA-Umgehung, Sitzungsübernahme | 1 |
| 10.2 | Bedingter Zugriff: Signale, Block- und Erlaubnisentscheidungen | 1 |
| 10.3 | SaaS-Auditprotokolle: Verwaltungsaktionen, App-Consents, Datenzugriffe | 1.5 |
| 10.4 | Cloud-Kontrollebene: Rollen, Richtlinien, Schlüsselmissbrauch | 1 |
| 10.5 | Endgeräte und MDM: Konformität, Sperren und Löschen aus der Ferne | 1 |
| 10.6 | E-Mail und Zusammenarbeit: Phishing-Reaktion, Postfachregeln, Weiterleitungen | 1.5 |
| 10.7 | Cloud-IR-Handbücher: Break-glass, Schlüsselrotation | 1 |
| 10.8 | Fehlersuche: Zeitversatz, Aufbewahrungsgrenzen der Protokolle | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Token lesen:** Lies die Nutzlast eines erfundenen Tokens und prüfe Ablauf und Aussteller.
2. **Zugriffsregeln:** Bilde drei Regeln des bedingten Zugriffs nach.
3. **Audit auswerten:** Finde riskante Consents und Weiterleitungsregeln.
4. **Schlüssel:** Melde Schlüssel, die älter als 90 Tage sind.
5. **Zeitversatz:** Zeige, wie Clock Skew die Gültigkeit verfälscht.

Die ausgearbeitete Übung mit Schritten steht in `10-cloud-identitaet-und-arbeitsplatz/10.1-cloud-identitaet-und-arbeitsplatz.md`.

#### Kontrollfragen
1. Warum prüft das reine Lesen eines JWT nichts?
2. Welche Signale verwendet bedingter Zugriff?
3. Warum sind Weiterleitungsregeln nach außen verdächtig?
4. Wie wirkt sich Zeitversatz auf Token aus?

---

### Modul 11: Compliance, Datenschutz und Legal Hold
* **Priorität:** 2
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: personenbezogene Daten in Beweismaterial schwärzen und das Ergebnis prüfen.
  * Nach Abschluss dieses Moduls kann der Lernende: eine Aufbewahrungsfrist und einen Legal Hold abbilden.
  * Nach Abschluss dieses Moduls kann der Lernende: ein manipulationssicheres Audit-Protokoll mit Hash-Kette führen und eine Änderung nachweisen.
  * Nach Abschluss dieses Moduls kann der Lernende: aufgabentrennung bei Freigaben prüfen.
  * Nach Abschluss dieses Moduls kann der Lernende: einen Vorfallbericht auf die Pflichtabschnitte prüfen.
* **Voraussetzungen:** Module 01 bis 10.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 11.1 | Datenschutz im Vorfall: Datenminimierung, Schwärzung in Beweisen | 1 |
| 11.2 | Aufbewahrung und Legal Hold: Fristen, Einfrieren von Protokollen und Beweisen | 1 |
| 11.3 | Audit-Spuren: Aktionen und Freigaben, unveränderliche Nachweise | 1.5 |
| 11.4 | Aufgabentrennung und Zugriff: Analyse getrennt von Ausführung, Break-glass | 1 |
| 11.5 | Berichtswesen: Struktur des Vorfallberichts, Nachweis von Maßnahmen | 1 |
| 11.6 | Dritte und Verträge: Meldefristen, AVV, DSGVO-Aspekte | 1.5 |
| 11.7 | Datenweitergabe: was geteilt werden darf, Need-to-know | 1 |
| 11.8 | Fehlerbilder: fehlende Beweise, unklare Freigaben | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Schwärzen:** Ersetze E-Mail-Adressen und Telefonnummern in einem Auszug.
2. **Aufbewahrung:** Bestimme, welche Protokolle gelöscht werden dürfen, mit und ohne Legal Hold.
3. **Hash-Kette:** Führe ein Audit-Protokoll und weise eine Änderung nach.
4. **Aufgabentrennung:** Finde Freigaben durch den Antragsteller.
5. **Bericht:** Prüfe einen Vorfallbericht auf Pflichtabschnitte.

Die ausgearbeitete Übung mit Schritten steht in `11-compliance-datenschutz-und-legal-hold/11.1-compliance-datenschutz-und-legal-hold.md`.

#### Kontrollfragen
1. Wofür braucht man Datenminimierung im Vorfall?
2. Was bewirkt ein Legal Hold?
3. Wie weist eine Hash-Kette Änderungen nach, und wo liegt ihre Grenze?
4. Was verlangt die Aufgabentrennung?

---

### Modul 12: Nachbetrachtung, Problemmanagement und Notfallplanung (BCDR)
* **Priorität:** 3
* **Zeitaufwand:** 9 UE
* **Überprüfbare Lernziele:**
  * Nach Abschluss dieses Moduls kann der Lernende: eine Nachbetrachtung (Postmortem) auf Pflichtabschnitte und schuldfreie Sprache prüfen.
  * Nach Abschluss dieses Moduls kann der Lernende: maßnahmen mit Verantwortlichen, Fristen und Prüfung verwalten.
  * Nach Abschluss dieses Moduls kann der Lernende: kennzahlen (MTTD, MTTR) aus Vorfalldaten berechnen.
  * Nach Abschluss dieses Moduls kann der Lernende: wiederkehrende Vorfälle zusammenfassen.
  * Nach Abschluss dieses Moduls kann der Lernende: rTO und RPO gegen Testergebnisse prüfen und den Reifegrad einstufen.
* **Voraussetzungen:** Module 01 bis 11.

#### Tabelle „Lerneinheiten laut Lehrplan“
| Einheit | Inhalt | Stunden (UE) |
| :--- | :--- | :--- |
| 12.1 | Postmortem-Struktur: Zeitleiste, Ursache, beitragende Faktoren, schuldfrei | 1 |
| 12.2 | Maßnahmen: Verantwortliche, Fristen, Prüfung, Priorisierung nach Risiko | 1 |
| 12.3 | Verbindung zum Problemmanagement: Wiederholer, Known Error, Umgehung | 1.5 |
| 12.4 | Verbesserung der Erkennung: neue Anwendungsfälle, Tuning, Ausmusterung | 1 |
| 12.5 | Härtungs-Fahrplan: Kontrolllücken schließen, Richtlinien | 1 |
| 12.6 | BCDR-Ableitungen: RTO/RPO, Wiederherstellungstests, Notfallhandbücher | 1.5 |
| 12.7 | Kennzahlen: MTTD, MTTR, Eindämmungszeit, Wiederholung | 1 |
| 12.8 | Reifegrad: ad hoc, definiert, gesteuert, optimiert; Übungshäufigkeit | 1 |

*Summe der Einheiten: 9 UE.*

#### Praxisaufgaben (Hands-on Lab)

1. **Postmortem prüfen:** Prüfe Pflichtabschnitte und schuldzuweisende Sprache.
2. **Maßnahmen:** Finde Maßnahmen ohne Verantwortliche, ohne Frist oder ohne Prüfung.
3. **Kennzahlen:** Berechne MTTD und MTTR.
4. **Wiederholer:** Gruppiere Vorfälle nach Ursache.
5. **BCDR und Reifegrad:** Prüfe RTO/RPO gegen Testergebnisse und stufe den Reifegrad ein.

Die ausgearbeitete Übung mit Schritten steht in `12-nachbetrachtung-problemmanagement-und-bcdr/12.1-nachbetrachtung-problemmanagement-und-bcdr.md`.

#### Kontrollfragen
1. Was bedeutet „schuldfrei“ in einer Nachbetrachtung?
2. Was gehört zu einer vollständigen Maßnahme?
3. Wie unterscheiden sich RTO und RPO?
4. Warum werden Wiederholer gruppiert?

---
