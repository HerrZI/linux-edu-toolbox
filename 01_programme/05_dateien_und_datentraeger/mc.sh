#!/bin/bash
# =============================================================================
# mc.sh
#
# Installiert: Midnight Commander
#   Zwei-Fenster-Dateimanager für das Terminal.
#
# GEHÖRT ZUSAMMEN: Dateimanager mit zwei Fenstern
#   weitere Skripte der Gruppe: krusader.sh
#
# Beschreibung: mc.md
# Aufruf:       bash mc.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y mc
