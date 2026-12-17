#!/bin/bash
# =============================================================================
# claude-desktop.sh
#
# Installiert: Claude Desktop
#   Die Desktop-App für den KI-Assistenten Claude von Anthropic.
#
# Beschreibung: claude-desktop.md
# Aufruf:       bash claude-desktop.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Hilfsprogramme, die für das Einrichten der Paketquelle nötig sind:
#   curl lädt Dateien aus dem Internet, gpg wandelt Schlüssel um,
#   ca-certificates wird für verschlüsselte Verbindungen (https) gebraucht.
sudo apt install -y curl gpg ca-certificates

# Schlüssel von Anthropic laden. Er bleibt im Textformat (.asc) und wird
# deshalb ohne Umwandlung direkt gespeichert.
sudo curl -fsSL https://downloads.claude.ai/claude-desktop/key.asc \
    -o /usr/share/keyrings/claude-desktop-archive-keyring.asc

# Adresse der Paketquelle eintragen.
echo "deb [arch=amd64,arm64 signed-by=/usr/share/keyrings/claude-desktop-archive-keyring.asc] https://downloads.claude.ai/claude-desktop/apt/stable stable main" \
    | sudo tee /etc/apt/sources.list.d/claude-desktop.list

# Paketlisten neu laden, damit apt die neue Quelle kennt.
sudo apt update

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y claude-desktop
