#!/bin/bash
# =============================================================================
# 7zip.sh
#
# Installiert: 7-Zip
#   Packt und entpackt 7z-Archive und viele andere Formate.
#
# GEHÖRT ZUSAMMEN: Archive packen und entpacken
#   weitere Skripte der Gruppe: unzip.sh
#
# Beschreibung: 7zip.md
# Aufruf:       bash 7zip.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y 7zip
