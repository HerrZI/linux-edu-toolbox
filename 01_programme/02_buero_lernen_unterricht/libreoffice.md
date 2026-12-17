# LibreOffice

Freies Büropaket für Texte, Tabellen, Präsentationen, Zeichnungen und Datenbanken, mit deutscher Oberfläche und deutscher Rechtschreibprüfung.

- Thema: Büro, Lernen, Unterricht
- Quelle: apt (Ubuntu)

## Pakete

Diese Pakete gehören zusammen und werden gemeinsam installiert.

| Paket | Zweck |
|---|---|
| `libreoffice` | Das komplette Büropaket: Writer, Calc, Impress, Draw, Base und Math |
| `libreoffice-l10n-de` | Deutsche Oberfläche |
| `libreoffice-help-de` | Deutsche Hilfe, auch ohne Internet (Taste F1) |
| `hunspell-de-de` | Deutsche Rechtschreibprüfung |
| `hyphen-de` | Deutsche Silbentrennung |
| `mythes-de` | Deutsches Wörterbuch für Synonyme (Thesaurus) |

## Installation

```bash
sudo apt install -y libreoffice libreoffice-l10n-de libreoffice-help-de hunspell-de-de hyphen-de mythes-de
```

Oder das Skript ausführen:

```bash
bash libreoffice.sh
```

## Hinweise

- Ist LibreOffice schon installiert, ergänzt der Befehl nur die fehlenden Pakete.
- LibreOffice richtet sich nach der Sprache des Systems. Erscheint es trotzdem auf Englisch, stellst du es unter `Tools` → `Options` → `Languages and Locales` → `General` bei `User interface` auf `German` um und startest es neu. Die Bezeichnungen können je nach Version leicht abweichen.
- LibreOffice und OnlyOffice lassen sich nebeneinander installieren.
