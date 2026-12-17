# Visual Studio Code

Code-Editor von Microsoft.

- Thema: Entwicklung
- Quelle: apt (Fremdquelle)
- Paket: `code`

## Installation

```bash
sudo apt install -y curl gpg ca-certificates

curl -fsSL https://packages.microsoft.com/keys/microsoft.asc \
    | sudo gpg --dearmor --yes -o /usr/share/keyrings/microsoft.gpg

echo "Types: deb
URIs: https://packages.microsoft.com/repos/code
Suites: stable
Components: main
Architectures: amd64
Signed-By: /usr/share/keyrings/microsoft.gpg" \
    | sudo tee /etc/apt/sources.list.d/vscode.sources

sudo apt update

sudo apt install -y code
```

Oder das Skript ausführen:

```bash
bash vscode.sh
```

## Hinweise

- Das Programm kommt nicht von Ubuntu, sondern direkt vom Hersteller (Fremdquelle). Das Skript richtet Schlüssel und Paketquelle selbst ein.
