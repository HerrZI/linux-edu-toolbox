#!/bin/bash
# =============================================================================
# heic.sh
#
# Installiert: Unterstützung für HEIC- und AVIF-Bilder
#   Der Bildbetrachter kann danach .heic-Dateien (Fotos vom iPhone) und
#   .avif-Dateien anzeigen. Im Terminal lassen sich die Bilder umwandeln.
#
# Beschreibung: heic.md
# Aufruf:       bash heic.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Paketlisten aktualisieren, damit apt die neuesten Versionen kennt.
sudo apt update

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
#   libheif-plugin-libde265  dekodiert HEVC und ist damit für HEIC-Dateien zuständig
#   libheif-plugin-aomdec    dekodiert AV1 und wird für AVIF-Dateien benötigt
#   libheif-examples         liefert die Befehle heif-dec (auch als heif-convert),
#                            heif-enc und heif-info
sudo apt install -y libheif-plugin-libde265 libheif-plugin-aomdec libheif-examples

# Hinweis für danach.
echo
echo "Fertig. Den Bildbetrachter jetzt vollständig schließen und die Datei erneut öffnen."
