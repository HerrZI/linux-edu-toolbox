#!/bin/bash
# =============================================================================
# onlyoffice.sh
#
# Installiert: OnlyOffice
#   Büropaket für Texte, Tabellen und Präsentationen mit guter Kompatibilität zu
#   Microsoft Office.
#
# Beschreibung: onlyoffice.md
# Aufruf:       bash onlyoffice.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Hilfsprogramme, die für das Einrichten der Paketquelle nötig sind:
#   curl lädt Dateien aus dem Internet, gpg wandelt Schlüssel um,
#   ca-certificates wird für verschlüsselte Verbindungen (https) gebraucht.
sudo apt install -y curl gpg ca-certificates

# Schlüssel von OnlyOffice laden und in das Format für apt umwandeln.
curl -fsSL https://download.onlyoffice.com/GPG-KEY-ONLYOFFICE \
    | sudo gpg --dearmor --yes -o /usr/share/keyrings/onlyoffice.gpg

# Adresse der Paketquelle eintragen. Das Wort "squeeze" ist kein Fehler:
# OnlyOffice verwendet diesen Namen für alle Debian- und Ubuntu-Versionen.
echo "deb [signed-by=/usr/share/keyrings/onlyoffice.gpg] https://download.onlyoffice.com/repo/debian squeeze main" \
    | sudo tee /etc/apt/sources.list.d/onlyoffice.list

# Paketlisten neu laden, damit apt die neue Quelle kennt.
sudo apt update

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y onlyoffice-desktopeditors
