#!/bin/bash
# =============================================================================
# btop.sh
#
# Installiert: btop
#   Prozessanzeige für das Terminal mit Diagrammen.
#
# GEHÖRT ZUSAMMEN: Prozess- und Systemanzeige
#   weitere Skripte der Gruppe: htop.sh, fastfetch.sh
#
# Beschreibung: btop.md
# Aufruf:       bash btop.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y btop
