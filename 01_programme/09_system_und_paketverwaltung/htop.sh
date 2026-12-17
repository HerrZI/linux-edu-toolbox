#!/bin/bash
# =============================================================================
# htop.sh
#
# Installiert: htop
#   Prozessanzeige für das Terminal.
#
# GEHÖRT ZUSAMMEN: Prozess- und Systemanzeige
#   weitere Skripte der Gruppe: btop.sh, fastfetch.sh
#
# Beschreibung: htop.md
# Aufruf:       bash htop.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y htop
