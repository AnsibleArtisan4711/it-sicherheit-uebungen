#!/usr/bin/env bash
# Modul 10: Governance, Risiko und Compliance. Rechnungen und Auswertungen mit erfundenen Daten (Python); keine rechtliche Bewertung.
. "$(dirname "$0")/../lab.sh"
lab_up
step "1. Governance: Dokumentenebenen Richtlinie, Standard, Verfahren, Leitfaden zuordnen"
python3 - <<'PY'
for d, e in [('Informationssicherheitsrichtlinie', 'Policy: verbindlich, kurz, Ziele'), ('Passwort mindestens 14 Zeichen', 'Standard: messbare Vorgabe'), ('Schritte zum Konto sperren', 'Procedure: Ablauf'), ('Tipps zur Passwortwahl', 'Guideline: Empfehlung')]: print('%-36s -> %s' % (d, e))
PY
step "2. Risikomanagement: Risikoregister mit Eintrittswahrscheinlichkeit mal Auswirkung (Rechnung)"
python3 - <<'PY'
r = [('Ransomware', 3, 5, 'mindern'), ('Rechenzentrum-Ausfall', 2, 4, 'übertragen (Versicherung/Cloud)'), ('Tippfehler im Wiki', 4, 1, 'akzeptieren'), ('Altsystem ohne Support', 4, 4, 'vermeiden/ablösen')]
for n, w, a, b in sorted(r, key=lambda x: -x[1] * x[2]): print('%-24s W=%d A=%d -> Risiko %2d  Behandlung: %s' % (n, w, a, w * a, b))
w = 0.3; sle = 200000; print('Jährlicher Erwartungswert (ALE) = Jahreshäufigkeit %.1f x Schaden %d EUR = %.0f EUR (erfundene Zahlen)' % (w, sle, w * sle))
PY
step "3. Compliance und Datenschutz: Datenarten und Pflichten zuordnen (Zuordnung, keine Rechtsberatung)"
python3 - <<'PY'
for d, k in [('Name, E-Mail', 'personenbezogen: Rechtsgrundlage, Löschfristen'), ('Gesundheitsdaten', 'besondere Kategorie: erhöhter Schutz'), ('Anonymisierte Statistik', 'nicht personenbezogen, wenn Rückschluss ausgeschlossen')]: print('%-26s -> %s' % (d, k))
PY
step "4. Drittanbieter-Risiko: Bewertung und Vertragsdokumente prüfen (Prüfliste)"
python3 - <<'PY'
pf = ['SLA', 'NDA', 'Auftragsverarbeitung', 'Auditrecht', 'Ausstiegsregel']
for lf, vorh in [('Lieferant A', pf), ('Lieferant B', ['SLA', 'NDA'])]: print('%-12s fehlt: %s' % (lf, [x for x in pf if x not in vorh] or 'nichts'))
PY
step "5. Audits und Assessments: Art und Zweck vergleichen (Zuordnung)"
python3 - <<'PY'
for a, z in [('Internes Audit', 'prüft eigene Einhaltung'), ('Externes Audit', 'unabhängiger Nachweis'), ('Schwachstellenscan', 'findet Lücken automatisiert'), ('Penetrationstest', 'nutzt Lücken im Auftrag aus')]: print('%-20s %s' % (a, z))
PY
step "6. Security Awareness: Klickrate einer Phishing-Simulation je Abteilung auswerten (Rechnung, erfundene Zahlen)"
python3 - <<'PY'
for abt, ges, klick, meld in [('Buchhaltung', 40, 6, 20), ('Entwicklung', 80, 4, 50)]: print('%-12s Klickrate %4.1f %%  Meldequote %4.1f %%' % (abt, 100 * klick / ges, 100 * meld / ges))
PY
step "7. Policy-Ausnahmen: Ausnahmen mit Frist und Kompensation führen (Modell)"
python3 - <<'PY'
import datetime
heute = datetime.date(2026, 11, 29)
for n, bis, komp in [('Alter FTP-Server', datetime.date(2026, 12, 31), 'Zugriff nur aus VLAN 20'), ('Testrechner ohne Verschlüsselung', datetime.date(2026, 6, 30), '-')]: print('%-34s bis %s Kompensation %-24s -> %s' % (n, bis, komp, 'gültig' if bis >= heute and komp != '-' else 'schließen oder erneut genehmigen'))
PY
step "8. Fehlersuche: unklarer Owner, fehlende Policy, offene Risiken priorisieren (Auswertung)"
python3 - <<'PY'
f = [('Audit: Zugriffsreview fehlt', None, 'hoch'), ('Risiko ohne Maßnahme seit 400 Tagen', 'it-leitung', 'hoch'), ('Veralteter Leitfaden', 'sec-team', 'niedrig')]
for n, o, p in sorted(f, key=lambda x: {'hoch': 0, 'niedrig': 1}[x[2]]): print('%-38s Owner=%-10s Prio=%-7s %s' % (n, o, p, '-> erst Owner benennen' if o is None else ''))
PY
