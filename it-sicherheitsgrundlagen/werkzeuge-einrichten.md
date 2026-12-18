# Ausstattung für das Sicherheitslabor

*Erstellt am 18.12.2026. Linux-Befehle wurden in Netzwerk-Namespaces getestet (`testlabor-namespaces.sh`), nicht in Hyper-V.*

## Was du brauchst

| Was | Wofür |
|---|---|
| `VM-WIN-SRV` (Windows Server), `192.168.50.10` | Module 4, 5, 7, 10, 11, 12 (NTFS, Firewall, RDP, Ereignisprotokoll) |
| `VM-LINUX` (Debian oder Ubuntu), `192.168.50.20` | Module 3, 4, 5, 6, 7, 10, 12 (`openssl`, POSIX-Rechte, `ufw`, `sshd`) |
| `VM-WIN-CLIENT` (Windows 11), `192.168.50.30` | Module 3, 5, 7, 10, 12 (Client, Wireshark, RDP) |
| privater Switch, Netz `192.168.50.0/24`, **kein** Internet | alle Tests; scanne nur diese VMs |
| Pakete auf `VM-LINUX` | `openssl`, `ufw`, `openssh-server`, `nmap`, `tcpdump`, `python3` |

## Vorbereiten

1. Baue die drei VMs auf und vergib die Adressen. Lege vor jeder Änderung einen Prüfpunkt an.
2. Kopiere die Hilfsdateien der Module (`phishing-check.py`, `*.eml`, `cvss31.py`, `ale.py`, `logzaehler.py`, `beispiel-sshd.log`) in einen Arbeitsordner.
3. Arbeite die Module der Reihe nach; die Soll-Dateien aus den Modulen 4 und 5 brauchst du in Modul 12.

## Testdaten

Fiktives Krankenhaus `med.example.com`, Firma `example.org`, Adressen aus Dokumentationsbereichen, Laborkennwörter nur im Labor. Private Schlüssel und Mitschnitte gehören nie in ein Repository.

## Aufräumen

Stelle nach Modul 12 jeden veränderten Zustand her. Lösche Testbenutzer (`userdel -r anna`, `userdel -r ben`), `/srv/projekt`, Test-Schlüssel, Zertifikate und Mitschnitte.
