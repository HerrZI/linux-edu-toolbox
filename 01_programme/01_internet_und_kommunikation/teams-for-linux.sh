#!/bin/bash
# =============================================================================
# teams-for-linux.sh
#
# Installiert: Microsoft Teams (Teams for Linux)
#   Inoffizielle Desktop-App für Microsoft Teams. Erscheint im Menü als „Portal
#   for Teams“.
#
# Beschreibung: teams-for-linux.md
# Aufruf:       bash teams-for-linux.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Flatpak bereitstellen und die Quelle Flathub eintragen. Beides passiert nur,
# falls es noch fehlt ("--if-not-exists").
sudo apt install -y flatpak
sudo flatpak remote-add --system --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

# Installieren. "--system" gilt für alle Benutzer, "flathub" ist die Quelle.
sudo flatpak install -y --system flathub com.github.IsmaelMartinez.teams_for_linux
