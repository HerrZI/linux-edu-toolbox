#!/bin/bash
# =============================================================================
# cmatrix.sh
#
# Installiert: cmatrix
#   „Matrix“-Effekt im Terminal.
#
# GEHÖRT ZUSAMMEN: Spielereien im Terminal
#   weitere Skripte der Gruppe: cowsay.sh, sl.sh, toilet.sh
#
# Beschreibung: cmatrix.md
# Aufruf:       bash cmatrix.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y cmatrix
