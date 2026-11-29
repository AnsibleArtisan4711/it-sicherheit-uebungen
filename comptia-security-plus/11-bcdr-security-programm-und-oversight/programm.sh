#!/usr/bin/env bash
# Modul 11: BCDR, Security-Programm und Management Oversight. Rechnungen mit erfundenen Daten (Python).
. "$(dirname "$0")/../lab.sh"
lab_up
step "1. Business Continuity: kritische Prozesse und Abhängigkeiten in eine Reihenfolge bringen (echte Sortierung)"
python3 - <<'PY'
dep = {'Webshop': ['Datenbank', 'Zahlungsdienst'], 'Datenbank': ['Storage'], 'Zahlungsdienst': [], 'Storage': []}
reihenfolge = []
def besuche(n):
    for d in dep[n]: besuche(d)
    if n not in reihenfolge: reihenfolge.append(n)
besuche('Webshop'); print('Wiederanlauf in dieser Reihenfolge:', ' -> '.join(reihenfolge))
PY
step "2. Disaster Recovery: Strategien nach Kosten und Wiederanlaufzeit vergleichen (Tabelle, erfundene Werte)"
python3 - <<'PY'
for s, rto, kosten in [('Cold Site', '72 h', 'niedrig'), ('Warm Site', '8 h', 'mittel'), ('Hot Site', '15 min', 'hoch')]: print('%-10s Wiederanlauf ca. %-7s Kosten %s' % (s, rto, kosten))
PY
step "3. RTO und RPO: Lücke zwischen Anforderung und Sicherungsrhythmus berechnen"
python3 - <<'PY'
for n, rpo_h, backup_h, rto_h, restore_h in [('Buchhaltung', 4, 24, 8, 6), ('Webshop', 1, 1, 2, 5)]:
    print('%-12s RPO %2d h vs. Sicherung alle %2d h -> %s | RTO %d h vs. Restore %d h -> %s' % (n, rpo_h, backup_h, 'LÜCKE' if backup_h > rpo_h else 'ok', rto_h, restore_h, 'LÜCKE' if restore_h > rto_h else 'ok'))
PY
step "4. Resilienz-Metriken: MTTD, MTTR und Verfügbarkeit aus Vorfällen berechnen (echte Rechnung)"
python3 - <<'PY'
v = [(10, 40), (30, 90), (5, 25)]   # (Minuten bis Erkennung, Minuten bis Behebung)
print('MTTD = %.1f Min, MTTR = %.1f Min' % (sum(a for a, b in v) / len(v), sum(b for a, b in v) / len(v)))
ausfall = sum(b for a, b in v); print('Verfügbarkeit im Monat (30 Tage): %.3f %%' % (100 * (1 - ausfall / (30 * 24 * 60))))
PY
step "5. Programm-Kennzahlen: KPI und KRI mit Schwellen auswerten"
python3 - <<'PY'
for n, w, grenze, richtung in [('Offene kritische Schwachstellen', 12, 10, 'max'), ('Awareness-Schulung abgeschlossen %', 92, 90, 'min'), ('Mittlere Zeit bis Patch (Tage)', 9, 14, 'max')]:
    ok = w <= grenze if richtung == 'max' else w >= grenze; print('%-38s Ist %-4s Ziel %s %-3s -> %s' % (n, w, '≤' if richtung == 'max' else '≥', grenze, 'ok' if ok else 'Ziel verfehlt'))
PY
step "6. Sicherheitskultur: Meldewege testen - Meldungen und Reaktionszeit (Auswertung)"
python3 - <<'PY'
m = [('Phishing-Mail gemeldet', 12), ('Verlorenes Gerät gemeldet', 95), ('Tailgating beobachtet', 300)]
for n, minuten in m: print('%-28s nach %3d Min -> %s' % (n, minuten, 'schnell' if minuten <= 30 else 'zu langsam: Meldeweg und Erreichbarkeit prüfen'))
PY
step "7. Roadmap: Maßnahmen nach Risikominderung je Aufwand ordnen (Rechnung)"
python3 - <<'PY'
m = [('MFA für Administratoren', 9, 2), ('Netzwerk neu segmentieren', 8, 8), ('Backup-Restore-Test', 7, 1), ('SIEM-Ausbau', 6, 7)]
for n, nutzen, aufwand in sorted(m, key=lambda x: -x[1] / x[2]): print('%-28s Nutzen %d Aufwand %d -> Verhältnis %.1f' % (n, nutzen, aufwand, nutzen / aufwand))
PY
step "8. Fehlersuche: Kennzahlen ohne Aussage und ungetestete Pläne erkennen (Prüfliste)"
python3 - <<'PY'
for n, hat_ziel, hat_owner, getestet in [('Anzahl Firewall-Regeln', False, False, True), ('DR-Plan Rechenzentrum', True, True, False)]:
    print('%-26s Ziel:%-5s Owner:%-5s getestet:%-5s -> %s' % (n, hat_ziel, hat_owner, getestet, 'Metrik ohne Ziel/Owner: kaum steuerbar' if not (hat_ziel and hat_owner) else 'Plan nie geübt: Übung ansetzen'))
PY
