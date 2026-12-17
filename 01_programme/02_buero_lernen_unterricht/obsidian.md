# Obsidian

Notizprogramm: Die Notizen sind einfache Markdown-Dateien in einem Ordner (dem „Vault“) und lassen sich untereinander verlinken.

- Thema: Büro, Lernen, Unterricht
- Quelle: Flatpak (Flathub)
- Paket: `md.obsidian.Obsidian`

## Installation

```bash
sudo apt install -y flatpak
sudo flatpak remote-add --system --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
sudo flatpak install -y --system flathub md.obsidian.Obsidian
```

Oder das Skript ausführen:

```bash
bash obsidian.sh
```

## Vault erstellen

Ein Vault ist ein ganz normaler Ordner. Obsidian legt darin die Notizen als `.md`-Dateien ab und speichert seine Einstellungen im versteckten Unterordner `.obsidian`.

1. Obsidian starten (über die Aktivitäten-Übersicht oder mit `flatpak run md.obsidian.Obsidian`).
2. Im Startfenster bei Bedarf oben die Sprache auf `Deutsch` stellen.
3. Bei `Neuen Vault erstellen` auf `Erstellen` klicken.
4. Einen Namen eingeben, z. B. `Notizen`.
5. Bei `Speicherort` auf `Durchsuchen` klicken und den Ordner wählen, in dem der Vault liegen soll, z. B. `~/Dokumente`.
6. Auf `Erstellen` klicken. Obsidian legt den Ordner an (im Beispiel `~/Dokumente/Notizen`) und öffnet ihn.

Einen vorhandenen Ordner mit Markdown-Dateien öffnet man im Startfenster stattdessen mit `Ordner als Vault öffnen`.

## Hinweise

- Die Bezeichnungen im Startfenster können je nach Version leicht abweichen.
- Das Flatpak darf auf das Home-Verzeichnis, auf `/media`, `/run/media` und `/mnt` zugreifen. Ein Vault muss in einem dieser Bereiche liegen.
- Das Skript installiert nur das Programm. Den Vault legt man danach selbst an.
- Ein Vault lässt sich sichern oder umziehen, indem man den Ordner kopiert (samt `.obsidian`).
- Rückgängig: `sudo flatpak uninstall --system md.obsidian.Obsidian`. Der Vault bleibt dabei erhalten.
