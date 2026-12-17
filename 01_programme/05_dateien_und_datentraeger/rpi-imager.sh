#!/bin/bash
# =============================================================================
# rpi-imager.sh
#
# Installiert: Raspberry Pi Imager
#   Beschreibt SD-Karten mit Betriebssystemen für den Raspberry Pi.
#
# GEHÖRT ZUSAMMEN: Datenträger einrichten und beschreiben
#   weitere Skripte der Gruppe: gparted.sh
#
# Beschreibung: rpi-imager.md
# Aufruf:       bash rpi-imager.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y rpi-imager
