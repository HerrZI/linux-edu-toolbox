#!/bin/bash
# =============================================================================
# remmina.sh
#
# Installiert: Remmina
#   Fernwartung: verbindet sich per RDP oder VNC mit anderen Rechnern.
#
# Pakete (gehören zusammen):
#   remmina             Fernwartungsprogramm
#   remmina-plugin-rdp  RDP-Erweiterung für Remmina
#
# Beschreibung: remmina.md
# Aufruf:       bash remmina.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y remmina remmina-plugin-rdp
