#!/bin/bash
# =============================================================================
# cowsay.sh
#
# Installiert: cowsay
#   Eine Kuh sagt im Terminal den angegebenen Text.
#
# GEHÖRT ZUSAMMEN: Spielereien im Terminal
#   weitere Skripte der Gruppe: cmatrix.sh, sl.sh, toilet.sh
#
# Beschreibung: cowsay.md
# Aufruf:       bash cowsay.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y cowsay
