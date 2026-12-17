#!/bin/bash
# =============================================================================
# docker.sh
#
# Installiert: Docker
#   Führt Programme in Containern aus. Docker Compose startet mehrere Container
#   zusammen.
#
# Pakete (gehören zusammen):
#   docker.io          Docker
#   docker-compose-v2  Docker Compose (funktioniert nur zusammen mit docker.io)
#
# Beschreibung: docker.md
# Aufruf:       bash docker.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y docker.io docker-compose-v2
