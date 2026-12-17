#!/bin/bash
# =============================================================================
# unzip.sh
#
# Installiert: unzip
#   Entpackt ZIP-Archive.
#
# GEHÖRT ZUSAMMEN: Archive packen und entpacken
#   weitere Skripte der Gruppe: 7zip.sh
#
# Beschreibung: unzip.md
# Aufruf:       bash unzip.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y unzip
