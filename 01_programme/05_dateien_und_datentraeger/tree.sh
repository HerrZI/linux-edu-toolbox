#!/bin/bash
# =============================================================================
# tree.sh
#
# Installiert: tree
#   Zeigt eine Ordnerstruktur als Baum an.
#
# Beschreibung: tree.md
# Aufruf:       bash tree.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y tree
