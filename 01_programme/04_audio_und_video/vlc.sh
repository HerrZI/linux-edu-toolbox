#!/bin/bash
# =============================================================================
# vlc.sh
#
# Installiert: VLC
#   Mediaplayer, der fast alle Audio- und Videoformate abspielt.
#
# Pakete (gehören zusammen):
#   vlc       Mediaplayer
#   vlc-l10n  Übersetzungen für VLC
#
# Beschreibung: vlc.md
# Aufruf:       bash vlc.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y vlc vlc-l10n
