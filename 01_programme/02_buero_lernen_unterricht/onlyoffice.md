# OnlyOffice

Büropaket für Texte, Tabellen und Präsentationen mit guter Kompatibilität zu Microsoft Office.

- Thema: Büro, Lernen, Unterricht
- Quelle: apt (Fremdquelle)
- Paket: `onlyoffice-desktopeditors`

## Installation

```bash
sudo apt install -y curl gpg ca-certificates

curl -fsSL https://download.onlyoffice.com/GPG-KEY-ONLYOFFICE \
    | sudo gpg --dearmor --yes -o /usr/share/keyrings/onlyoffice.gpg

echo "deb [signed-by=/usr/share/keyrings/onlyoffice.gpg] https://download.onlyoffice.com/repo/debian squeeze main" \
    | sudo tee /etc/apt/sources.list.d/onlyoffice.list

sudo apt update

sudo apt install -y onlyoffice-desktopeditors
```

Oder das Skript ausführen:

```bash
bash onlyoffice.sh
```

## Hinweise

- Das Programm kommt nicht von Ubuntu, sondern direkt vom Hersteller (Fremdquelle). Das Skript richtet Schlüssel und Paketquelle selbst ein.
- Während der Installation erscheint die Lizenz der Microsoft-Schriftarten, die bestätigt werden muss.
