#!/bin/bash
# =============================================================================
# toilet.sh
#
# Installiert: toilet
#   Schreibt Text in großer Schrift ins Terminal.
#
# GEHÖRT ZUSAMMEN: Spielereien im Terminal
#   weitere Skripte der Gruppe: cmatrix.sh, cowsay.sh, sl.sh
#
# Beschreibung: toilet.md
# Aufruf:       bash toilet.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y toilet
