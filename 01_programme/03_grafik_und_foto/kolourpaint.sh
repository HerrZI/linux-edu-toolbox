#!/bin/bash
# =============================================================================
# kolourpaint.sh
#
# Installiert: KolourPaint
#   Einfaches Malprogramm (ähnlich wie Paint unter Windows): Bilder zeichnen,
#   zuschneiden und kleine Änderungen vornehmen.
#
# Beschreibung: kolourpaint.md
# Aufruf:       bash kolourpaint.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y kolourpaint
