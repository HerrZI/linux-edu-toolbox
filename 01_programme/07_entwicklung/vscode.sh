#!/bin/bash
# =============================================================================
# vscode.sh
#
# Installiert: Visual Studio Code
#   Code-Editor von Microsoft.
#
# Beschreibung: vscode.md
# Aufruf:       bash vscode.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Hilfsprogramme, die für das Einrichten der Paketquelle nötig sind:
#   curl lädt Dateien aus dem Internet, gpg wandelt Schlüssel um,
#   ca-certificates wird für verschlüsselte Verbindungen (https) gebraucht.
sudo apt install -y curl gpg ca-certificates

# Schlüssel von Microsoft laden und in das Format für apt umwandeln.
curl -fsSL https://packages.microsoft.com/keys/microsoft.asc \
    | sudo gpg --dearmor --yes -o /usr/share/keyrings/microsoft.gpg

# Adresse der Paketquelle eintragen. Dateiname und Inhalt entsprechen genau
# dem, was das VS-Code-Paket später selbst anlegt (keine doppelten Einträge).
echo "Types: deb
URIs: https://packages.microsoft.com/repos/code
Suites: stable
Components: main
Architectures: amd64
Signed-By: /usr/share/keyrings/microsoft.gpg" \
    | sudo tee /etc/apt/sources.list.d/vscode.sources

# Paketlisten neu laden, damit apt die neue Quelle kennt.
sudo apt update

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y code
