# Marp CLI

Erzeugt aus Markdown-Dateien Präsentationen als PDF, HTML oder PowerPoint. Der Befehl heißt `marp`.

- Thema: Büro, Lernen, Unterricht
- Quelle: npm (Paketverwaltung von Node.js), Node.js und npm aus apt (Ubuntu)
- Pakete: `nodejs`, `npm` (apt), `@marp-team/marp-cli` (npm, systemweit)

## Voraussetzungen

- **Node.js und npm**: Marp CLI ist ein Node.js-Programm. Das Skript installiert beide selbst über apt.
- **Chromium-basierter Browser** (z. B. Google Chrome): Marp braucht ihn, um PDF-Dateien zu erzeugen. Das Skript installiert keinen Browser, prüft am Ende aber, ob einer vorhanden ist (Google Chrome, Chromium, Microsoft Edge oder Brave), und gibt sonst einen Hinweis aus. Ohne Browser erzeugt Marp nur HTML.

## Installation

```bash
sudo apt install -y nodejs npm
sudo npm install -g @marp-team/marp-cli
marp --version
```

Oder das Skript ausführen:

```bash
bash marp-cli.sh
```

Ein erneuter Aufruf installiert Marp CLI noch einmal in der neuesten Version (Aktualisierung).
