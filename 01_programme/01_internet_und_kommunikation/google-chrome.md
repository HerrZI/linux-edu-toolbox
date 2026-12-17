# Google Chrome

Der Webbrowser von Google.

- Thema: Internet und Kommunikation
- Quelle: apt (Fremdquelle)
- Paket: `google-chrome-stable`

## Installation

```bash
sudo apt install -y curl gpg ca-certificates

curl -fsSL https://dl.google.com/linux/linux_signing_key.pub \
    | sudo gpg --dearmor --yes -o /usr/share/keyrings/google-chrome.gpg

echo "Types: deb
URIs: https://dl.google.com/linux/chrome-stable/deb/
Suites: stable
Components: main
Architectures: amd64
Signed-By: /usr/share/keyrings/google-chrome.gpg" \
    | sudo tee /etc/apt/sources.list.d/google-chrome.sources

sudo apt update

sudo apt install -y google-chrome-stable
```

Oder das Skript ausführen:

```bash
bash google-chrome.sh
```

## Hinweise

- Das Programm kommt nicht von Ubuntu, sondern direkt vom Hersteller (Fremdquelle). Das Skript richtet Schlüssel und Paketquelle selbst ein.
