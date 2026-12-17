#!/bin/bash
# =============================================================================
# gparted.sh
#
# Installiert: GParted
#   Partitionen anlegen, verschieben, vergrößern und verkleinern.
#
# GEHÖRT ZUSAMMEN: Datenträger einrichten und beschreiben
#   weitere Skripte der Gruppe: rpi-imager.sh
#
# Beschreibung: gparted.md
# Aufruf:       bash gparted.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y gparted
