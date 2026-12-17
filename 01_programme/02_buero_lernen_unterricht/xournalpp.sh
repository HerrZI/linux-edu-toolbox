#!/bin/bash
# =============================================================================
# xournalpp.sh
#
# Installiert: Xournal++
#   Handschriftliche Notizen schreiben und PDF-Dateien beschriften.
#
# GEHÖRT ZUSAMMEN: Schreiben und Zeichnen auf dem Bildschirm
#   weitere Skripte der Gruppe: gromit-mpx.sh
#
# Beschreibung: xournalpp.md
# Aufruf:       bash xournalpp.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y xournalpp
