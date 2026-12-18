# Ausstattung für das Härtungslabor

*Erstellt am 18.12.2026. Die Skripte wurden in Netzwerk-Namespaces eines Containers getestet, nicht in Hyper-V.*

## Was du brauchst

| Was | Wofür |
|---|---|
| `vm01` (Debian 12 oder Ubuntu Server 24.04 LTS), `10.14.0.1` | alle Module; hier wird gehärtet |
| `cl01` (Verwaltungsrechner mit SSH-Client), `10.14.0.2` | Module 5, 6, 9 |
| privater Switch `Lab-Haertung`, Netz `10.14.0.0/24` | Internet nur in einer Vorphase für die Pakete |
| Pakete auf `vm01` | `lynis`, `auditd`, `acl`, `libpam-pwquality`, `libpwquality-tools`, `pamtester`, `apparmor`, `apparmor-utils`, `aide`, `fail2ban`, `unattended-upgrades`, `needrestart`, `nftables`, `netcat-openbsd`, `curl`; auf `cl01` zusätzlich `pip install ssh-audit` |

## Vorbereiten

1. Baue beide VMs, vergib die Adressen und lege auf `vm01` vor **jeder** Änderung einen Prüfpunkt an (Hyper-V-Manager, Kontextmenü der VM, **nicht bestätigt**).
2. Installiere die Pakete in der Internetphase und trenne danach die Verbindung ins Internet.
3. Halte bei SSH-, PAM-, sudo- und Firewall-Änderungen immer eine zweite Root-Sitzung offen.

## Skripte

Die Skripte ändern Dateien unter `/etc` des Testrechners (Konten `t14…`, `login.defs`, SSH-Dateien), starten auditd und laden Regeln. Sie stellen den Ausgangszustand wieder her. **Nicht auf einem produktiven Rechner ausführen.** Die Namespaces `p14-cl` und `p14-srv` entfernt `lab_down` aus `lab.sh`.

## Testdaten

Alle Konten, Adressen und Kennwörter sind erfunden. Private Schlüssel gehören nie in ein Repository.

## Aufräumen

Prüfe `getent passwd | grep t14`, `ls /etc/sudoers.d`, `ip netns list`, `findmnt | grep p14` und `sudo auditctl -l`; lösche die Prüfpunkte erst nach der Abnahme.
