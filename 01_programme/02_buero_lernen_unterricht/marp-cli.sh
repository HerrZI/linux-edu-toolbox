#!/bin/bash
# =============================================================================
# marp-cli.sh
#
# Installiert: Marp CLI
#   Erzeugt aus Markdown-Dateien Präsentationen als PDF, HTML oder PowerPoint.
#   Der Befehl heißt "marp".
#
# Pakete:
#   nodejs               Node.js (apt, Voraussetzung)
#   npm                  Paketverwaltung für Node.js (apt, Voraussetzung)
#   @marp-team/marp-cli  Marp CLI (npm, systemweit)
#
# Für PDF-Dateien braucht Marp einen Chromium-basierten Browser
# (z. B. Google Chrome). Den installiert dieses Skript nicht.
#
# Beschreibung: marp-cli.md
# Aufruf:       bash marp-cli.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden. Ein erneuter Aufruf
# installiert Marp CLI in der neuesten Version.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# 1. Node.js und npm aus den Ubuntu-Quellen installieren.
#    "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y nodejs npm

# 2. Marp CLI über npm für alle Benutzer installieren ("-g" = global).
sudo npm install -g @marp-team/marp-cli

# 3. Prüfen, ob der Befehl funktioniert: gibt die Version aus.
marp --version

# 4. Hinweis auf den Browser: Marp braucht für PDF-Dateien einen
#    Chromium-basierten Browser. Gesucht wird nach den üblichen Befehlen.
#    Fehlt ein Browser, gibt das Skript nur einen Hinweis aus und
#    installiert selbst keinen.
if command -v google-chrome >/dev/null 2>&1 \
    || command -v google-chrome-stable >/dev/null 2>&1 \
    || command -v chromium >/dev/null 2>&1 \
    || command -v chromium-browser >/dev/null 2>&1 \
    || command -v microsoft-edge >/dev/null 2>&1 \
    || command -v brave-browser >/dev/null 2>&1; then
    echo "Chromium-basierter Browser gefunden: Marp kann PDF-Dateien erzeugen."
else
    echo "HINWEIS: Kein Chromium-basierter Browser gefunden (z. B. Google Chrome)."
    echo "         Marp braucht ihn, um PDF-Dateien zu erzeugen."
    echo "         HTML-Folien funktionieren auch ohne Browser."
fi
