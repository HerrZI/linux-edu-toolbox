#!/bin/bash
# =============================================================================
# gthumb.sh
#
# Installiert: gThumb
#   Bildbetrachter mit einfacher Bildverwaltung und -bearbeitung.
#
# Beschreibung: gthumb.md
# Aufruf:       bash gthumb.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y gthumb
