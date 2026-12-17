#!/bin/bash
# =============================================================================
# extension-manager.sh
#
# Installiert: Extension Manager
#   Programm zum Verwalten von GNOME-Erweiterungen: suchen, installieren,
#   ein- und ausschalten und einstellen.
#
# Beschreibung: extension-manager.md
# Aufruf:       bash extension-manager.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y gnome-shell-extension-manager
