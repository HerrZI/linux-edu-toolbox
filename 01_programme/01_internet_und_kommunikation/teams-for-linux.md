# Microsoft Teams (Teams for Linux)

Inoffizielle Desktop-App für Microsoft Teams. Erscheint im Menü als „Portal for Teams“.

- Thema: Internet und Kommunikation
- Quelle: Flatpak (Flathub)
- Paket: `com.github.IsmaelMartinez.teams_for_linux`

## Installation

```bash
sudo apt install -y flatpak
sudo flatpak remote-add --system --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
sudo flatpak install -y --system flathub com.github.IsmaelMartinez.teams_for_linux
```

Oder das Skript ausführen:

```bash
bash teams-for-linux.sh
```
