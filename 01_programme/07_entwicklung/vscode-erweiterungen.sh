#!/bin/bash
# =============================================================================
# vscode-erweiterungen.sh
#
# Installiert: Erweiterungen für Visual Studio Code
#   Acht nützliche Erweiterungen ("Extensions") und die deutsche Oberfläche
#   für VS Code.
#
# GEHÖRT ZUSAMMEN: Visual Studio Code
#   weitere Skripte der Gruppe: vscode.sh (muss VORHER gelaufen sein)
#
# Beschreibung: vscode-erweiterungen.md
# Aufruf:       bash vscode-erweiterungen.sh   (OHNE sudo, braucht kein Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Nicht als root starten, sonst landen die Erweiterungen beim Benutzer root.
# Erweiterungen gelten immer nur für den Benutzer, der das Skript startet.
# ($EUID ist die Nummer des Benutzers, 0 bedeutet root.)
if [ "$EUID" -eq 0 ]; then
    echo "ABBRUCH: Bitte OHNE sudo starten."
    exit 1
fi

# Prüfen, ob Visual Studio Code installiert ist.
# ("command -v NAME" ist wahr, wenn es den Befehl NAME gibt.)
if ! command -v code > /dev/null; then
    echo "ABBRUCH: Visual Studio Code (Befehl \"code\") ist nicht installiert."
    echo "Bitte zuerst ausführen: bash vscode.sh"
    exit 1
fi

# Erweiterungen installieren. VS Code lädt sie selbst aus dem Marketplace
# und legt sie in ~/.vscode/extensions/ ab. VS Code muss dafür nicht
# geöffnet sein. Ist eine Erweiterung schon installiert, passiert nichts.
# Eine Erweiterung auslassen: ein # vor ihre Zeile setzen.

# Sprache
code --install-extension ms-ceintl.vscode-language-pack-de          # Deutsche Oberfläche

# KI-Assistenten (nach der Installation ist jeweils eine Anmeldung nötig)
code --install-extension anthropic.claude-code                      # Claude Code
code --install-extension google.gemini-cli-vscode-ide-companion     # Begleiter für Gemini CLI

# Erweiterungen zu anderen Programmen
code --install-extension ms-vscode.powershell                       # PowerShell (braucht PowerShell)
code --install-extension ms-azuretools.vscode-containers            # Container Tools (braucht Docker)

# Betrachter und Editoren für besondere Dateitypen
code --install-extension tomoki1207.pdf                             # PDF-Dateien anzeigen
code --install-extension henoc.svgeditor                            # SVG-Grafiken bearbeiten
code --install-extension nobuyuki-inaba.simple-excel-editor         # Excel-Dateien bearbeiten

# Oberfläche auf Deutsch stellen. Das Sprachpaket allein genügt nicht:
# In der Datei ~/.vscode/argv.json muss zusätzlich  "locale": "de"  stehen.
# Das Skript legt die Datei nur an, wenn es sie noch nicht gibt. Eine
# vorhandene Datei bleibt unverändert.
if [ ! -e "$HOME/.vscode/argv.json" ]; then
    mkdir -p "$HOME/.vscode"
    echo '{ "locale": "de" }' > "$HOME/.vscode/argv.json"
    echo "Sprache auf Deutsch gestellt."
elif grep -q '"locale"' "$HOME/.vscode/argv.json"; then
    echo "Sprache ist bereits eingestellt, nichts geändert."
else
    echo "HINWEIS: Die Sprache wurde NICHT umgestellt, weil es die Datei"
    echo "~/.vscode/argv.json schon gibt. In VS Code von Hand umstellen:"
    echo "Strg+Umschalt+P, \"Configure Display Language\", \"Deutsch\" wählen."
fi

echo "War VS Code gerade geöffnet: einmal schließen und neu starten."
