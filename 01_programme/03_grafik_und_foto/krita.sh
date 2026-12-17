#!/bin/bash
# =============================================================================
# krita.sh
#
# Installiert: Krita
#   Malprogramm für digitales Zeichnen und Malen.
#
# Beschreibung: krita.md
# Aufruf:       bash krita.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y krita
