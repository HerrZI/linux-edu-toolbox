# Extension Manager

Programm zum Verwalten von GNOME-Erweiterungen: suchen, installieren, ein- und ausschalten und einstellen. Hier wird es gebraucht, um die Erweiterungen dieses Ordners später ein- oder auszuschalten und einzustellen. Für die Installation der Erweiterungen ist es nicht nötig.

- Art: Programm, Quelle apt (Ubuntu)
- Paket: `gnome-shell-extension-manager`

## Installation

```bash
sudo apt install -y gnome-shell-extension-manager
```

Oder das Skript ausführen:

```bash
bash extension-manager.sh
```

## Hinweise

- Anders als die Erweiterungen gilt das Programm für alle Benutzer und braucht deshalb `sudo`. Das Skript fragt selbst nach dem Passwort.
- Nach dem Anmelden zeigt der Extension Manager, ob jede Erweiterung zur GNOME-Version passt.
