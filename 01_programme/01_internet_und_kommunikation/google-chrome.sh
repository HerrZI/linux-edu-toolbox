#!/bin/bash
# =============================================================================
# google-chrome.sh
#
# Installiert: Google Chrome
#   Der Webbrowser von Google.
#
# Beschreibung: google-chrome.md
# Aufruf:       bash google-chrome.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Hilfsprogramme, die für das Einrichten der Paketquelle nötig sind:
#   curl lädt Dateien aus dem Internet, gpg wandelt Schlüssel um,
#   ca-certificates wird für verschlüsselte Verbindungen (https) gebraucht.
sudo apt install -y curl gpg ca-certificates

# Schlüssel von Google laden. Damit prüft apt, dass die Pakete wirklich von
# Google stammen. "gpg --dearmor" wandelt den Schlüssel in das Format um,
# das apt erwartet.
curl -fsSL https://dl.google.com/linux/linux_signing_key.pub \
    | sudo gpg --dearmor --yes -o /usr/share/keyrings/google-chrome.gpg

# Adresse der Paketquelle eintragen. Dateiname und Inhalt entsprechen genau
# dem, was das Chrome-Paket später selbst anlegt (keine doppelten Einträge).
echo "Types: deb
URIs: https://dl.google.com/linux/chrome-stable/deb/
Suites: stable
Components: main
Architectures: amd64
Signed-By: /usr/share/keyrings/google-chrome.gpg" \
    | sudo tee /etc/apt/sources.list.d/google-chrome.sources

# Paketlisten neu laden, damit apt die neue Quelle kennt.
sudo apt update

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y google-chrome-stable
