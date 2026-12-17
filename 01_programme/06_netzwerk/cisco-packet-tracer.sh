#!/bin/bash
# =============================================================================
# cisco-packet-tracer.sh
#
# Installiert: Cisco Packet Tracer
#   Simuliert Netzwerke mit Cisco-Geräten, für Ausbildung und Unterricht.
#
# Beschreibung: cisco-packet-tracer.md
# Aufruf:       bash cisco-packet-tracer.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Der Ordner, in dem dieses Skript liegt.
SKRIPTORDNER="$(dirname "$(readlink -f "$0")")"

# Die .deb-Datei suchen: zuerst neben diesem Skript, dann in ~/Downloads.
# Der Stern (*) steht für beliebige Zeichen, so passt auch eine neuere
# Versionsnummer im Dateinamen. Bei mehreren Treffern gewinnt der letzte
# ("sort -V" sortiert nach Versionsnummer, "tail -n 1" behält die letzte Zeile).
DEB_DATEI="$(ls -1 "$SKRIPTORDNER"/CiscoPacketTracer*.deb "$HOME"/Downloads/CiscoPacketTracer*.deb 2>/dev/null | sort -V | tail -n 1 || true)"

# Keine Datei gefunden: Hinweis ausgeben und mit Fehler beenden.
if [ -z "$DEB_DATEI" ]; then
    echo "NICHT installiert: Die Datei CiscoPacketTracer*.deb fehlt."
    echo "Bitte herunterladen und in einen dieser Ordner legen:"
    echo "    $SKRIPTORDNER"
    echo "    $HOME/Downloads"
    exit 1
fi

# Installieren. apt holt fehlende Abhängigkeiten aus den Paketquellen. Weil
# $DEB_DATEI ein vollständiger Pfad ist, erkennt apt die Datei als Datei.
echo "Datei: $DEB_DATEI"
sudo apt install -y "$DEB_DATEI"
