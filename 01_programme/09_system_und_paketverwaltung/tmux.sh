#!/bin/bash
# =============================================================================
# tmux.sh
#
# Installiert: tmux
#   Mehrere Terminals in einem Fenster; Sitzungen laufen im Hintergrund weiter.
#
# Beschreibung: tmux.md
# Aufruf:       bash tmux.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y tmux
