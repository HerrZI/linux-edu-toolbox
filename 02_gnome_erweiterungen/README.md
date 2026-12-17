# 02_gnome_erweiterungen – GNOME-Erweiterungen installieren

GNOME-Erweiterungen für Ubuntu 26.04 LTS, dazu der Extension Manager, mit dem man sie verwaltet. Erweiterungen sind kleine Zusätze für die Oberfläche, z. B. ein Symbol in der oberen Leiste. Sie kommen von der offiziellen Seite https://extensions.gnome.org.

## Aufbau

Pro Erweiterung zwei Dateien mit gleichem Namen:

- `NAME.md` – kurze Beschreibung und die Installationsbefehle zum Kopieren
- `NAME.sh` – Skript, das genau diese Erweiterung installiert und sie einschaltet oder ausgeschaltet lässt (siehe Spalte „Zustand“ in der Übersicht)

Dazu kommen `extension-manager.md` und `.sh` für das Verwaltungsprogramm sowie `alle_installieren.sh` für alles auf einmal.

## Benutzung

In einem Terminal auf dem Desktop, als der Benutzer, der die Erweiterungen bekommen soll, nicht mit `sudo` davor:

```bash
bash alle_installieren.sh        # alles
bash caffeine.sh                 # nur eine Erweiterung
```

Danach einmal ab- und wieder anmelden. Erst dann lädt GNOME die Erweiterungen.

`alle_installieren.sh` arbeitet in dieser Reihenfolge:

1. Zuerst `extension-manager.sh`. Nur dafür wird nach dem sudo-Passwort gefragt.
2. Danach alle anderen `.sh`-Dateien dieses Ordners in alphabetischer Reihenfolge.
3. Am Ende steht, ob alles geklappt hat oder welche Skripte einen Fehler hatten. Bei einem Fehler geht es mit dem nächsten Skript weiter.

## Übersicht

„Zustand“ ist der Zustand nach der Installation: „an“ heißt, das Skript schaltet die Erweiterung ein; „aus“ heißt, sie wird nur installiert.

| Name | Kurzbeschreibung | Zustand |
|---|---|---|
| [Extension Manager](extension-manager.md) | Programm zum Verwalten der Erweiterungen (apt, braucht sudo) | – |
| [Blur my Shell](blur-my-shell.md) | Zeichnet die obere Leiste, die Übersicht und andere Teile der Oberfläche weich (Unschärfe-Effekt). | an |
| [Caffeine](caffeine.md) | Setzt Bildschirmschoner und automatischen Standby per Schalter aus (im Menü oben rechts), z. B. beim Präsentieren oder bei langen Downloads. | an |
| [GSConnect](gsconnect.md) | Verbindet den Rechner mit einem Android-Handy über die App „KDE Connect“: Dateien senden, Benachrichtigungen am Rechner sehen, gemeinsame Zwischenablage. | an |

## Hinweise

- Die Erweiterungen landen ohne root-Rechte in `~/.local/share/gnome-shell/extensions/` und gelten nur für den angemeldeten Benutzer.
- Alle Skripte können gefahrlos mehrfach ausgeführt werden.
- Eine ausgeschaltet installierte Erweiterung (Zustand „aus“) schaltet man nach dem Anmelden im Extension Manager ein oder mit `gnome-extensions enable KENNUNG`. Die Kennung steht in der jeweiligen `.md`.
- Die Skripte installieren nur die Erweiterungen. Deren Einstellungen stehen danach auf den Standardwerten.
- Das Symbol des Extension Managers ist unter Ubuntu 26.04 grau-grün und nicht blau wie auf der Seite des Programms. Es ist dasselbe Programm; das Symbolthema Yaru bringt ein eigenes Symbol mit.
- Ubuntu Dock, Desktop Icons, AppIndicators und Tiling Assistant bringt Ubuntu selbst mit, sie fehlen deshalb hier.

## Neue Erweiterung aufnehmen

1. `.md` und `.sh` einer ähnlichen Erweiterung kopieren (z. B. `caffeine`).
2. Name, Beschreibung und `KENNUNG` anpassen. Die Kennung zeigt auf einem Rechner mit der Erweiterung der Befehl `gnome-extensions list`.
3. Die Erweiterung oben in die Übersicht eintragen.

In `alle_installieren.sh` ist kein Eintrag nötig: Jede `.sh`-Datei in diesem Ordner wird automatisch mit ausgeführt. Eine Erweiterung auslassen: ihre `.sh`-Datei umbenennen (z. B. in `NAME.sh.aus`).
