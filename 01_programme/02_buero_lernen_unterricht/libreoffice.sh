#!/bin/bash
# =============================================================================
# libreoffice.sh
#
# Installiert: LibreOffice
#   Freies Büropaket für Texte, Tabellen, Präsentationen, Zeichnungen und
#   Datenbanken, mit deutscher Oberfläche und deutscher Rechtschreibprüfung.
#
# Pakete (gehören zusammen):
#   libreoffice          Das komplette Büropaket
#   libreoffice-l10n-de  Deutsche Oberfläche
#   libreoffice-help-de  Deutsche Hilfe, auch ohne Internet (Taste F1)
#   hunspell-de-de       Deutsche Rechtschreibprüfung
#   hyphen-de            Deutsche Silbentrennung
#   mythes-de            Deutsches Wörterbuch für Synonyme (Thesaurus)
#
# Beschreibung: libreoffice.md
# Aufruf:       bash libreoffice.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y libreoffice libreoffice-l10n-de libreoffice-help-de hunspell-de-de hyphen-de mythes-de
