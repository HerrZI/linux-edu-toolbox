# Claude Desktop

Die Desktop-App für den KI-Assistenten Claude von Anthropic.

- Thema: Internet und Kommunikation
- Quelle: apt (Fremdquelle)
- Paket: `claude-desktop`

## Installation

```bash
sudo apt install -y curl gpg ca-certificates

sudo curl -fsSL https://downloads.claude.ai/claude-desktop/key.asc \
    -o /usr/share/keyrings/claude-desktop-archive-keyring.asc

echo "deb [arch=amd64,arm64 signed-by=/usr/share/keyrings/claude-desktop-archive-keyring.asc] https://downloads.claude.ai/claude-desktop/apt/stable stable main" \
    | sudo tee /etc/apt/sources.list.d/claude-desktop.list

sudo apt update

sudo apt install -y claude-desktop
```

Oder das Skript ausführen:

```bash
bash claude-desktop.sh
```

## Hinweise

- Das Programm kommt nicht von Ubuntu, sondern direkt vom Hersteller (Fremdquelle). Das Skript richtet Schlüssel und Paketquelle selbst ein.
