# HEIC- und AVIF-Bilder

Unterstützung für die Bildformate HEIC (Fotos vom iPhone) und AVIF: Der Bildbetrachter kann solche Dateien danach anzeigen, und im Terminal lassen sie sich in JPEG oder PNG umwandeln.

- Thema: Grafik und Fotos
- Quelle: apt (Ubuntu)
- Pakete: `libheif-plugin-libde265`, `libheif-plugin-aomdec`, `libheif-examples`

| Paket | Aufgabe |
|---|---|
| `libheif-plugin-libde265` | dekodiert HEVC und ist damit für HEIC-Dateien zuständig |
| `libheif-plugin-aomdec` | dekodiert AV1 und wird für AVIF-Dateien benötigt |
| `libheif-examples` | liefert die Befehle `heif-dec` (auch als `heif-convert`), `heif-enc` und `heif-info` |

## Installation

```bash
sudo apt update
sudo apt install -y libheif-plugin-libde265 libheif-plugin-aomdec libheif-examples
```

Oder das Skript ausführen:

```bash
bash heic.sh
```

## Nach der Installation

Den Bildbetrachter vollständig schließen und die Datei erneut öffnen.

## Benutzung im Terminal

Angaben zu einem Bild anzeigen (Größe, Farbtiefe, enthaltene Bilder):

```bash
heif-info bild.heic
```

Ein Bild in JPEG umwandeln (für PNG die Endung `.png` angeben):

```bash
heif-dec bild.heic bild.jpg
```

Alle HEIC-Dateien im aktuellen Ordner in JPEG umwandeln:

```bash
for datei in *.heic; do heif-dec "$datei" "${datei%.heic}.jpg"; done
```
