#!/usr/bin/env bash
# Gemeinsame Hilfen der Übungsreihe CompTIA Security+ Grundlagen. Nur im Testlabor ausführen.
# Alle Dateien liegen unter /tmp/sp26 und werden am Ende gelöscht. Es werden nur Rechner und Adressen des Labors benutzt (127.0.0.1, Dokumentationsadressen).
# Die Skripte nutzen echte Werkzeuge (openssl, hashlib, sqlite3, nft, nmap, tcpdump, gpg), soweit im Container vorhanden; die Daten sind erfunden.
W=/tmp/sp26
step() { echo; echo "## $*"; }
cmd() { echo "\$ $*"; "$@" 2>&1; return $?; }
run() { echo "\$ $1"; bash -c "$1" 2>&1; return $?; }
lab_down() { rm -rf "$W"; }
lab_up() { lab_down >/dev/null 2>&1; mkdir -p "$W"; chmod 777 "$W"; cd "$W" || exit 1; }
trap 'lab_down >/dev/null 2>&1' EXIT
