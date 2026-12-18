# Ausstattung für das Labor Passwort- und Secrets-Verwaltung

*Erstellt am 18.12.2026. Die Skripte wurden im Container geprüft, nicht in Hyper-V.*

## Was du brauchst

| Was | Wofür |
|---|---|
| ein Wegwerf-Linux-Rechner (Ubuntu 24.04 im Test) | alle Module |
| `python3` mit den Paketen `cryptography` und `bcrypt` | Module 2 und 4 |
| `git` | Modul 5 |
| `gpg` | Modul 4 |
| `age` (im Test 1.1.1) | Modul 7 |
| `openssl` | Modul 2 |
| optional: Hyper-V-VM | echtes Labor, im Kurs nicht aufgebaut |
| OpenBao oder HashiCorp Vault | nur zum späteren Nachprüfen von `beispiel_cli.txt`, im Kurs nicht ausgeführt |

## Vorbereiten

1. Pakete installieren (Ubuntu): `sudo apt install python3 python3-cryptography python3-bcrypt git gnupg age openssl`. Paketnamen und Versionen sind im Test nicht einzeln geprüft; prüfe mit `python3 -c "import cryptography, bcrypt"`, `git --version`, `gpg --version`, `age --version`.
2. Alle Skripte nacheinander: `bash run_all.sh` im Kursordner. Die Skripte legen Dateien nur unter `/tmp/p63` an und räumen am Ende auf; `~/.gnupg` und vorhandene Git-Verzeichnisse bleiben unberührt.
3. **Nur erfundene Geheimnisse verwenden** (`Beispiel-…`), nie echte Passwörter.

## Testdaten

Alle Werte, Passwörter, Namen und Schlüssel sind erfunden und gelten nur im Labor.

## Aufräumen

Prüfe nach den Läufen: `ls /tmp/p63` (muss fehlen).
