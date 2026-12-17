#!/bin/bash
# =============================================================================
# curl.sh
#
# Installiert: curl
#   Ruft Daten von URLs ab (Kommandozeile).
#
# Beschreibung: curl.md
# Aufruf:       bash curl.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y curl
