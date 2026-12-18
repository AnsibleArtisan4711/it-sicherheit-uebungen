# Ausstattung für das Labor Schwachstellenmanagement

*Erstellt am 18.12.2026. Die Skripte wurden im Container mit zwei Netzwerk-Namespaces geprüft, nicht in Hyper-V und nicht mit Windows.*

## Was du brauchst

| Was | Wofür |
|---|---|
| ein Wegwerf-Linux-Rechner (Ubuntu 24.04 im Test), `root` | Module 3, 4, 10, 12, 13 |
| `python3` | alle Module mit Skripten |
| Pakete `nmap` (im Test 7.94SVN), `nginx`, `openssh-server`, `socat`, `openssl`, `iproute2` | Module 3, 4, 10, 12, 13 |
| `dpkg` und `apt-get` (Debian oder Ubuntu) | Modul 7 |
| optional: Hyper-V-VMs `scan01`, `lx01`, `win01` | echtes Labor, im Kurs nicht aufgebaut |
| Greenbone Community Containers oder Nessus Essentials | Modul 6, im Kurs nicht ausgeführt |

## Vorbereiten

1. `sudo apt install nmap nginx openssh-server socat openssl iproute2 python3` (Paketnamen für Ubuntu; der Dienst `nginx` und `sshd` des Pakets muss nicht laufen, die Skripte starten eigene Prozesse in den Namespaces).
2. Alle Skripte nacheinander: `sudo bash run_all.sh` im Kursordner. Die Skripte bauen mit `lab.sh` die Namespaces `p15-sc` und `p15-lx` auf und räumen am Ende auf.
3. **Nur eigene Systeme oder Systeme mit schriftlicher Freigabe scannen.** Die Skripte scannen nur das Labornetz `10.15.0.0/24` im Namespace.

## Testdaten

Funde, Hinweise, Ausnahmen, Verläufe und Namen sind erfunden und gelten nur im Labor.

## Aufräumen

Prüfe nach den Läufen: `ip netns list` (keine Namespaces `p15-…`), `pgrep -af 'nginx|socat|http.server'` (keine Treffer vom Labor).
