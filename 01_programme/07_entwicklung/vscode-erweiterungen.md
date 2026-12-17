# VS-Code-Erweiterungen

Acht nützliche Erweiterungen („Extensions“) für Visual Studio Code und die deutsche Oberfläche.

- Thema: Entwicklung
- Quelle: Marketplace von VS Code (Befehl `code --install-extension`)
- Braucht: [Visual Studio Code](vscode.md), kein sudo

| Erweiterung | Kennung | Zweck |
|---|---|---|
| Deutsches Sprachpaket | `ms-ceintl.vscode-language-pack-de` | Deutsche Oberfläche |
| Claude Code | `anthropic.claude-code` | KI-Assistent |
| Gemini CLI Companion | `google.gemini-cli-vscode-ide-companion` | KI-Assistent (Begleiter für Gemini CLI) |
| PowerShell | `ms-vscode.powershell` | PowerShell-Skripte schreiben und ausführen |
| Container Tools | `ms-azuretools.vscode-containers` | Docker-Container verwalten |
| PDF | `tomoki1207.pdf` | PDF-Dateien anzeigen |
| SVG Editor | `henoc.svgeditor` | SVG-Grafiken bearbeiten |
| Simple Excel Editor | `nobuyuki-inaba.simple-excel-editor` | Excel-Dateien bearbeiten |

## Installation

```bash
code --install-extension ms-ceintl.vscode-language-pack-de
code --install-extension anthropic.claude-code
code --install-extension google.gemini-cli-vscode-ide-companion
code --install-extension ms-vscode.powershell
code --install-extension ms-azuretools.vscode-containers
code --install-extension tomoki1207.pdf
code --install-extension henoc.svgeditor
code --install-extension nobuyuki-inaba.simple-excel-editor
```

Oberfläche auf Deutsch stellen (nur wenn es die Datei noch nicht gibt):

```bash
mkdir -p ~/.vscode
echo '{ "locale": "de" }' > ~/.vscode/argv.json
```

Oder das Skript ausführen (ohne `sudo` davor):

```bash
bash vscode-erweiterungen.sh
```

## Hinweise

- Erweiterungen gelten nur für den Benutzer, der sie installiert. Sie landen in `~/.vscode/extensions/`.
- VS Code muss dafür nicht geöffnet und noch nie gestartet worden sein. Das Skript kann also direkt nach `vscode.sh` laufen.
- Gibt es `~/.vscode/argv.json` schon, ändert das Skript sie nicht. Sprache dann in VS Code umstellen: Strg+Umschalt+P, „Configure Display Language“, „Deutsch“.
- Die Erweiterungen PowerShell und Container Tools lassen sich immer installieren, nützen aber erst, wenn PowerShell und [Docker](../08_virtualisierung_und_container/docker.md) installiert sind.
- Claude Code und Gemini brauchen nach der Installation eine Anmeldung.
- Andere Einstellungen von VS Code (`settings.json`, Tastenkürzel) ändert das Skript nicht.
- Schlägt eine Erweiterung fehl, bricht das Skript dort ab. Einfach noch einmal starten.
- Rückgängig: `code --uninstall-extension KENNUNG`.

## Gehört zusammen

Gruppe „Visual Studio Code“: der Editor und seine Erweiterungen.

- [Visual Studio Code](vscode.md) – Code-Editor von Microsoft. Muss zuerst installiert sein.
