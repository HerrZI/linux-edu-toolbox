#!/bin/bash
# =============================================================================
# fastfetch.sh
#
# Installiert: fastfetch
#   Zeigt Systeminformationen im Terminal.
#
# GEHÖRT ZUSAMMEN: Prozess- und Systemanzeige
#   weitere Skripte der Gruppe: htop.sh, btop.sh
#
# Beschreibung: fastfetch.md
# Aufruf:       bash fastfetch.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y fastfetch
