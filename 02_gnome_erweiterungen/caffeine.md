# Caffeine

Setzt Bildschirmschoner und automatischen Standby per Schalter aus (im Menü oben rechts), z. B. beim Präsentieren oder bei langen Downloads.

- Art: GNOME-Erweiterung, Quelle extensions.gnome.org
- Kennung: `caffeine@patapon.info`
- Zustand nach der Installation: eingeschaltet (das Skript schaltet sie ein)

## Installation

Ohne `sudo`, in einem Terminal auf dem Desktop:

```bash
GNOME_VERSION="$(gnome-shell --version | cut -d' ' -f3 | cut -d. -f1)"
curl -fsSL -o /tmp/caffeine.zip "https://extensions.gnome.org/download-extension/caffeine@patapon.info.shell-extension.zip?shell_version=$GNOME_VERSION"
gnome-extensions install --force /tmp/caffeine.zip
```

Danach einmal ab- und wieder anmelden. Dann einschalten:

```bash
gnome-extensions enable caffeine@patapon.info
```

Oder das Skript ausführen (schaltet die Erweiterung schon vor dem Anmelden ein):

```bash
bash caffeine.sh
```

## Hinweise

- Das Skript installiert nur die Erweiterung. Ihre Einstellungen stehen danach auf den Standardwerten.
- Zeigt der Extension Manager nach dem Anmelden „veraltet“ oder einen Fehler, gibt es die Erweiterung noch nicht für diese GNOME-Version.
- Rückgängig: `gnome-extensions uninstall caffeine@patapon.info`
