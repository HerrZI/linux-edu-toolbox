#!/bin/bash
# =============================================================================
# gromit-mpx.sh
#
# Installiert: Gromit-MPX
#   Direkt auf den Bildschirm zeichnen, z. B. beim Präsentieren.
#
# GEHÖRT ZUSAMMEN: Schreiben und Zeichnen auf dem Bildschirm
#   weitere Skripte der Gruppe: xournalpp.sh
#
# Beschreibung: gromit-mpx.md
# Aufruf:       bash gromit-mpx.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Flatpak bereitstellen und die Quelle Flathub eintragen. Beides passiert nur,
# falls es noch fehlt ("--if-not-exists").
sudo apt install -y flatpak
sudo flatpak remote-add --system --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

# Installieren. "--system" gilt für alle Benutzer, "flathub" ist die Quelle.
sudo flatpak install -y --system flathub net.christianbeier.Gromit-MPX
