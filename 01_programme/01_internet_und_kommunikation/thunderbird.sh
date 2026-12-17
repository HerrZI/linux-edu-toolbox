#!/bin/bash
# =============================================================================
# thunderbird.sh
#
# Installiert: Thunderbird
#   E-Mail-Programm von Mozilla mit Kalender und Adressbuch.
#
# Pakete (gehören zusammen):
#   thunderbird               E-Mail-Programm
#   thunderbird-locale-de     Thunderbird auf Deutsch
#   thunderbird-locale-en     Thunderbird auf Englisch
#   thunderbird-locale-en-us  Thunderbird auf Englisch (USA)
#
# HINWEIS: Ubuntu liefert Thunderbird nur noch als Snap aus. Die apt-Pakete
#   sind Übergangspakete: "thunderbird" installiert bei der Einrichtung das
#   Snap-Paket "thunderbird". Die Sprachpakete sind leer, denn das Snap bringt
#   alle Sprachen schon mit.
#
# Beschreibung: thunderbird.md
# Aufruf:       bash thunderbird.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y thunderbird thunderbird-locale-de thunderbird-locale-en thunderbird-locale-en-us
