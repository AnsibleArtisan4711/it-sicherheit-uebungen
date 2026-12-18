# Befehle und Aussagen, die nicht bestätigt sind

Prüfliste für den ersten Durchlauf in einer eigenen Umgebung: Befund und Datum eintragen, danach den Hinweis in der Übung entfernen. Legende: **L** = im Labor (Cloud-Container) ausgeführt; **–** = nicht ausgeführt.

| Modul | Befehl oder Aussage | Status | Nächster Schritt |
|---|---|---|---|
| alle | Einsatz in einem echten SIEM (Sentinel, Splunk, Elastic, Wazuh usw.) | – | in einer Testumgebung nachbauen; Abfragesprachen (KQL, SPL) lernen |
| 01 bis 12 | Python-Skripte und Hilfsfunktionen | L | mit einer anderen Python-Version wiederholen |
| 02 | Zeit- und Formatverhalten echter Quellen | – (erfundene Zeilen) | mit echten Logs aus einem Testsystem prüfen |
| 04 | Technik-Kennungen nach MITRE ATT&CK; Sigma-Regeln | – (aus dem Allgemeinwissen) | gegen die MITRE-Seite prüfen; Regeln in Sigma übersetzen |
| 07 | STIX-/TAXII-Austausch, echte Feeds | – (Objekt nicht validiert) | mit offiziellen Werkzeugen validieren |
| 08 | Leistung und Kosten eines Produkts | – (Modell, erfundene Preise) | mit Preisliste und Messungen des Produkts ersetzen |
| 09 | SOAR-Produkte, Aktionen auf Konten und Geräten | – (nur Logik) | in einer Testumgebung mit Testkonten üben |
| 10 | Cloud-Protokollfelder, Berechtigungsnamen | – (Beispielnamen) | gegen die Produktdokumentation prüfen |
| 11 | Rechtliche Anforderungen (Datenschutz, Aufbewahrung) | – | mit Datenschutz und Recht klären |
| 12 | Wiederherstellung eines echten SIEM | – (nur Dateisicherung) | Wiederherstellungstest des Produkts planen |
