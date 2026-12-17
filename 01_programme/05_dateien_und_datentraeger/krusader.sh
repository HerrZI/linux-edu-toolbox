#!/bin/bash
# =============================================================================
# krusader.sh
#
# Installiert: Krusader
#   Zwei-Fenster-Dateimanager (KDE). Verwendet KRename, KDiff3 und Kate als
#   eingebaute Werkzeuge.
#
# Pakete (gehören zusammen):
#   krusader  Zwei-Fenster-Dateimanager
#   krename   Viele Dateien auf einmal umbenennen
#   kdiff3    Dateien und Ordner vergleichen und zusammenführen
#   kate      Texteditor, zum Bearbeiten von Dateien (Taste F4)
#
# GEHÖRT ZUSAMMEN: Dateimanager mit zwei Fenstern
#   weitere Skripte der Gruppe: mc.sh
#
# Beschreibung: krusader.md
# Aufruf:       bash krusader.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y krusader krename kdiff3 kate
