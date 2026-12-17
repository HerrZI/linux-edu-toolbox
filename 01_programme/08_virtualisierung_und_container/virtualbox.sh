#!/bin/bash
# =============================================================================
# virtualbox.sh
#
# Installiert: VirtualBox
#   Virtuelle Maschinen ausführen.
#
# Beschreibung: virtualbox.md
# Aufruf:       bash virtualbox.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y virtualbox
