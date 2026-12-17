# Thunderbird

E-Mail-Programm von Mozilla mit Kalender und Adressbuch.

- Thema: Internet und Kommunikation
- Quelle: apt (Ubuntu), das Programm selbst kommt als Snap

## Pakete

Diese Pakete gehören zusammen und werden gemeinsam installiert.

| Paket | Zweck |
|---|---|
| `thunderbird` | E-Mail-Programm |
| `thunderbird-locale-de` | Thunderbird auf Deutsch |
| `thunderbird-locale-en` | Thunderbird auf Englisch |
| `thunderbird-locale-en-us` | Thunderbird auf Englisch (USA) |

## Hinweis: apt-Paket und Snap

Ubuntu liefert Thunderbird nur noch als Snap aus. Die vier apt-Pakete sind
Übergangspakete: Sie enthalten das Programm nicht selbst, sondern `thunderbird`
installiert bei der Einrichtung das Snap-Paket `thunderbird`. Die Sprachpakete
sind leer, denn das Snap bringt alle Sprachen schon mit.

Nach der Installation prüfen:

```bash
snap list thunderbird
```

## Installation

```bash
sudo apt install -y thunderbird thunderbird-locale-de thunderbird-locale-en thunderbird-locale-en-us
```

Oder das Skript ausführen:

```bash
bash thunderbird.sh
```
