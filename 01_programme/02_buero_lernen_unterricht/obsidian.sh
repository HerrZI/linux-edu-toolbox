#!/bin/bash
# =============================================================================
# obsidian.sh
#
# Installiert: Obsidian
#   Notizprogramm: Die Notizen sind einfache Markdown-Dateien in einem Ordner
#   (dem "Vault") und lassen sich untereinander verlinken.
#
# Beschreibung: obsidian.md   (dort steht auch, wie man einen Vault erstellt)
# Aufruf:       bash obsidian.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Flatpak bereitstellen und die Quelle Flathub eintragen. Beides passiert nur,
# falls es noch fehlt ("--if-not-exists").
sudo apt install -y flatpak
sudo flatpak remote-add --system --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

# Installieren. "--system" gilt für alle Benutzer, "flathub" ist die Quelle.
sudo flatpak install -y --system flathub md.obsidian.Obsidian
