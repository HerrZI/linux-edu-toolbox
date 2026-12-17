# GSConnect

Verbindet den Rechner mit einem Android-Handy über die App „KDE Connect“: Dateien senden, Benachrichtigungen am Rechner sehen, gemeinsame Zwischenablage.

- Art: GNOME-Erweiterung, Quelle extensions.gnome.org
- Kennung: `gsconnect@andyholmes.github.io`
- Zustand nach der Installation: eingeschaltet (das Skript schaltet sie ein)

## Installation

Ohne `sudo`, in einem Terminal auf dem Desktop:

```bash
GNOME_VERSION="$(gnome-shell --version | cut -d' ' -f3 | cut -d. -f1)"
curl -fsSL -o /tmp/gsconnect.zip "https://extensions.gnome.org/download-extension/gsconnect@andyholmes.github.io.shell-extension.zip?shell_version=$GNOME_VERSION"
gnome-extensions install --force /tmp/gsconnect.zip
```

Danach einmal ab- und wieder anmelden. Dann einschalten:

```bash
gnome-extensions enable gsconnect@andyholmes.github.io
```

Oder das Skript ausführen (schaltet die Erweiterung schon vor dem Anmelden ein):

```bash
bash gsconnect.sh
```

## Hinweise

- Das Handy muss danach in den Einstellungen von GSConnect gekoppelt werden.
- Rechner und Handy müssen im selben Netz sein. Ist eine Firewall (`ufw`) eingeschaltet, müssen die Ports 1714–1764 (TCP und UDP) frei sein.
- Ubuntu 26.04 hat GSConnect auch als apt-Paket, aber in einer älteren Version. Deshalb kommt es hier wie die anderen von extensions.gnome.org.
- Das Skript installiert nur die Erweiterung. Ihre Einstellungen stehen danach auf den Standardwerten.
- Zeigt der Extension Manager nach dem Anmelden „veraltet“ oder einen Fehler, gibt es die Erweiterung noch nicht für diese GNOME-Version.
- Rückgängig: `gnome-extensions uninstall gsconnect@andyholmes.github.io`
