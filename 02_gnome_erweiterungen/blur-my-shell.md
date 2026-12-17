# Blur my Shell

Zeichnet die obere Leiste, die Übersicht und andere Teile der Oberfläche weich (Unschärfe-Effekt).

- Art: GNOME-Erweiterung, Quelle extensions.gnome.org
- Kennung: `blur-my-shell@aunetx`
- Zustand nach der Installation: eingeschaltet (das Skript schaltet sie ein)

## Installation

Ohne `sudo`, in einem Terminal auf dem Desktop:

```bash
GNOME_VERSION="$(gnome-shell --version | cut -d' ' -f3 | cut -d. -f1)"
curl -fsSL -o /tmp/blur-my-shell.zip "https://extensions.gnome.org/download-extension/blur-my-shell@aunetx.shell-extension.zip?shell_version=$GNOME_VERSION"
gnome-extensions install --force /tmp/blur-my-shell.zip
```

Danach einmal ab- und wieder anmelden. Dann einschalten:

```bash
gnome-extensions enable blur-my-shell@aunetx
```

Oder das Skript ausführen (schaltet die Erweiterung schon vor dem Anmelden ein):

```bash
bash blur-my-shell.sh
```

## Hinweise

- Das Skript installiert nur die Erweiterung. Ihre Einstellungen stehen danach auf den Standardwerten.
- Zeigt der Extension Manager nach dem Anmelden „veraltet“ oder einen Fehler, gibt es die Erweiterung noch nicht für diese GNOME-Version.
- Rückgängig: `gnome-extensions uninstall blur-my-shell@aunetx`
