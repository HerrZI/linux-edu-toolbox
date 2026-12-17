#!/bin/bash
# =============================================================================
# ncdu.sh
#
# Installiert: ncdu
#   Zeigt im Terminal, welche Ordner wie viel Speicherplatz belegen.
#
# Beschreibung: ncdu.md
# Aufruf:       bash ncdu.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y ncdu
