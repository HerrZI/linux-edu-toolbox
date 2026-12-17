#!/bin/bash
# =============================================================================
# sl.sh
#
# Installiert: sl
#   Dampflok, die durchs Terminal fährt, wenn man sich bei "ls" vertippt.
#
# GEHÖRT ZUSAMMEN: Spielereien im Terminal
#   weitere Skripte der Gruppe: cmatrix.sh, cowsay.sh, toilet.sh
#
# Beschreibung: sl.md
# Aufruf:       bash sl.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y sl
