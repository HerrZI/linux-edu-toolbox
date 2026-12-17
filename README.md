![linux-edu-toolbox: Tux mit Doktorhut am Laptop, daneben ein Werkzeugkasten, aus dem Programme aufsteigen, und ein QR-Code zum Repository](bilder/banner-qr.png)

# 🐧 linux-edu-toolbox

**Linux für die Schule: Programme, Einstellungen und Anleitungen, die sich im Schulalltag bewährt haben.**

Diese Sammlung richtet sich an Schülerinnen, Schüler und Lehrkräfte, die Linux in der Schule oder für die Schule einsetzen wollen. Zu jedem Programm gibt es eine kurze Beschreibung und ein Skript, das die Installation übernimmt. Du suchst dir aus, was du brauchst.

Grundlage ist **Ubuntu 26.04 LTS** mit der GNOME-Oberfläche. Die meisten Programme sollten aber auch unter anderen Debian-basierten Betriebssystemen funktionieren.

## 🚀 Schnellstart

Öffne ein Terminal und lade die Sammlung herunter:

```bash
sudo apt install -y git
git clone https://github.com/HerrZI/linux-edu-toolbox.git
cd linux-edu-toolbox
```

Installiere dann ein Programm deiner Wahl, zum Beispiel Obsidian:

```bash
bash 01_programme/02_buero_lernen_unterricht/obsidian.sh
```

Starte die Skripte ohne `sudo` davor. Wenn Administratorrechte nötig sind, fragt das Skript selbst nach deinem Passwort.

## 🎯 Was brauchst du?

| Ich möchte … | Programm |
|---|---|
| Texte, Tabellen und Präsentationen bearbeiten | [LibreOffice](01_programme/02_buero_lernen_unterricht/libreoffice.md) oder [OnlyOffice](01_programme/02_buero_lernen_unterricht/onlyoffice.md) |
| PDF-Arbeitsblätter ausfüllen und handschriftlich mitschreiben | [Xournal++](01_programme/02_buero_lernen_unterricht/xournalpp.md) |
| Notizen sammeln und miteinander verknüpfen | [Obsidian](01_programme/02_buero_lernen_unterricht/obsidian.md) |
| konzentriert in Abschnitten mit Pausen lernen | [Solanum](01_programme/02_buero_lernen_unterricht/solanum.md) |
| beim Präsentieren direkt auf den Bildschirm zeichnen | [Gromit-MPX](01_programme/02_buero_lernen_unterricht/gromit-mpx.md) |
| verhindern, dass der Bildschirm beim Präsentieren ausgeht | [Caffeine](02_gnome_erweiterungen/caffeine.md) |
| ein Erklärvideo vom Bildschirm aufnehmen | [Kooha](01_programme/04_audio_und_video/kooha.md) |
| Videos und Musik in fast jedem Format abspielen | [VLC](01_programme/04_audio_und_video/vlc.md) |
| Ablaufpläne, Netzwerkpläne oder UML-Diagramme zeichnen | [draw.io](01_programme/03_grafik_und_foto/drawio.md) |
| an Besprechungen in Microsoft Teams teilnehmen | [Teams for Linux](01_programme/01_internet_und_kommunikation/teams-for-linux.md) |
| Dateien zwischen Android-Handy und Rechner austauschen | [GSConnect](02_gnome_erweiterungen/gsconnect.md) |
| Netzwerke simulieren | [Cisco Packet Tracer](01_programme/06_netzwerk/cisco-packet-tracer.md) |
| eine SD-Karte für den Raspberry Pi vorbereiten | [Raspberry Pi Imager](01_programme/05_dateien_und_datentraeger/rpi-imager.md) |
| programmieren | [Visual Studio Code](01_programme/07_entwicklung/vscode.md) und [Git](01_programme/07_entwicklung/git.md) |

## 📦 Alle Programme

| Thema | Programme |
|---|---|
| 💬 **Internet und Kommunikation** | [Claude Desktop](01_programme/01_internet_und_kommunikation/claude-desktop.md), [Google Chrome](01_programme/01_internet_und_kommunikation/google-chrome.md), [Teams for Linux](01_programme/01_internet_und_kommunikation/teams-for-linux.md), [Thunderbird](01_programme/01_internet_und_kommunikation/thunderbird.md) |
| 📝 **Büro, Lernen, Unterricht** | [Gromit-MPX](01_programme/02_buero_lernen_unterricht/gromit-mpx.md), [LibreOffice](01_programme/02_buero_lernen_unterricht/libreoffice.md), [Marp CLI](01_programme/02_buero_lernen_unterricht/marp-cli.md), [Obsidian](01_programme/02_buero_lernen_unterricht/obsidian.md), [OnlyOffice](01_programme/02_buero_lernen_unterricht/onlyoffice.md), [Solanum](01_programme/02_buero_lernen_unterricht/solanum.md), [Xournal++](01_programme/02_buero_lernen_unterricht/xournalpp.md) |
| 🎨 **Grafik und Fotos** | [draw.io](01_programme/03_grafik_und_foto/drawio.md), [gThumb](01_programme/03_grafik_und_foto/gthumb.md), [HEIC- und AVIF-Bilder](01_programme/03_grafik_und_foto/heic.md), [KolourPaint](01_programme/03_grafik_und_foto/kolourpaint.md), [Krita](01_programme/03_grafik_und_foto/krita.md) |
| 🎬 **Audio und Video** | [Kooha](01_programme/04_audio_und_video/kooha.md), [VLC](01_programme/04_audio_und_video/vlc.md) |
| 💾 **Dateien und Datenträger** | [7-Zip](01_programme/05_dateien_und_datentraeger/7zip.md), [GParted](01_programme/05_dateien_und_datentraeger/gparted.md), [Krusader](01_programme/05_dateien_und_datentraeger/krusader.md), [Midnight Commander](01_programme/05_dateien_und_datentraeger/mc.md), [ncdu](01_programme/05_dateien_und_datentraeger/ncdu.md), [Raspberry Pi Imager](01_programme/05_dateien_und_datentraeger/rpi-imager.md), [tree](01_programme/05_dateien_und_datentraeger/tree.md), [unzip](01_programme/05_dateien_und_datentraeger/unzip.md) |
| 🌐 **Netzwerk** | [Cisco Packet Tracer](01_programme/06_netzwerk/cisco-packet-tracer.md), [curl](01_programme/06_netzwerk/curl.md), [Remmina](01_programme/06_netzwerk/remmina.md), [Wireshark](01_programme/06_netzwerk/wireshark.md) |
| 💻 **Entwicklung** | [Git](01_programme/07_entwicklung/git.md), [Visual Studio Code](01_programme/07_entwicklung/vscode.md), [VS-Code-Erweiterungen](01_programme/07_entwicklung/vscode-erweiterungen.md) |
| 🧪 **Virtualisierung und Container** | [Docker](01_programme/08_virtualisierung_und_container/docker.md), [VirtualBox](01_programme/08_virtualisierung_und_container/virtualbox.md) |
| ⚙️ **System** | [btop](01_programme/09_system_und_paketverwaltung/btop.md), [fastfetch](01_programme/09_system_und_paketverwaltung/fastfetch.md), [htop](01_programme/09_system_und_paketverwaltung/htop.md), [tmux](01_programme/09_system_und_paketverwaltung/tmux.md) |
| 🎉 **Spaß im Terminal** | [cmatrix](01_programme/10_spass/cmatrix.md), [cowsay](01_programme/10_spass/cowsay.md), [sl](01_programme/10_spass/sl.md), [toilet](01_programme/10_spass/toilet.md) |

Alle auf einmal installieren:

```bash
bash 01_programme/alle_installieren.sh
```

- Das dauert eine Weile. Bleib in der Nähe, denn zwischendurch fragt das Skript nach deinem Passwort und du musst Lizenzen bestätigen.
- Für Packet Tracer lädst du vorher die Installationsdatei herunter, siehe [Beschreibung](01_programme/06_netzwerk/cisco-packet-tracer.md). Fehlt sie, wird nur dieses Programm übersprungen und am Ende als Fehler gemeldet.
- Möchtest du ein Programm auslassen, benenne seine Skriptdatei vorher um, zum Beispiel `krita.sh` in `krita.sh.aus`.

Starte den Rechner danach einmal neu.

## 🧩 GNOME-Erweiterungen

Kleine Zusätze für die Oberfläche: [Blur my Shell](02_gnome_erweiterungen/blur-my-shell.md), [Caffeine](02_gnome_erweiterungen/caffeine.md) und [GSConnect](02_gnome_erweiterungen/gsconnect.md), dazu der [Extension Manager](02_gnome_erweiterungen/extension-manager.md) zum Verwalten.

Alle auf einmal installieren:

```bash
bash 02_gnome_erweiterungen/alle_installieren.sh
```

Melde dich danach einmal ab und wieder an. Mehr dazu steht in der [Übersicht der Erweiterungen](02_gnome_erweiterungen/README.md).

## 🔌 Hardware

- [DisplayLink-Treiber](03_hardware/displaylink.md): für Dockingstationen und Bildschirmadapter mit DisplayLink-Technik

Installiere hier nur, was zu deinem Gerät passt. Alle Treiber auf einmal installierst du so:

```bash
bash 03_hardware/alle_installieren.sh
```

## 📖 Anleitungen

- [Thunderbird](04_anleitungen/thunderbird.md): typische Probleme mit Exchange-Postfächern lösen, Signatur einrichten, Ansicht anpassen
- [Outlook-Mails öffnen](04_anleitungen/outlook-mails-oeffnen.md): `.msg`-Dateien in das offene Format `.eml` umwandeln
- [Transparentes Terminal](04_anleitungen/transparentes-terminal.md): die Deckkraft von Ptyxis einstellen

## 🗂️ So ist die Sammlung aufgebaut

Zu jedem Programm gehören zwei Dateien mit gleichem Namen:

- **`NAME.md`** beschreibt das Programm und enthält die Befehle zum Kopieren.
- **`NAME.sh`** installiert das Programm. Die Skripte sind auf Deutsch kommentiert, du kannst also nachlesen, was jeder Schritt macht.

In den Ordnern `01_programme`, `02_gnome_erweiterungen` und `03_hardware` liegt außerdem ein **`alle_installieren.sh`**. Es startet alle Skripte des Ordners nacheinander. Neue Skripte nimmt es automatisch mit auf.

## ⚠️ Gut zu wissen

- **Erst lesen, dann starten.** Die Skripte installieren Software auf deinem Rechner. Wirf vorher einen Blick in die Beschreibung, dort stehen auch Besonderheiten. Für Packet Tracer brauchst du zum Beispiel ein Konto bei netacad.com.
- **Schulgeräte:** Kläre mit der zuständigen Administration, ob du Programme installieren darfst.
- **Herkunft der Programme:** Vieles kommt direkt aus den Ubuntu-Paketquellen, einiges von Flathub oder vom Hersteller. Die Quelle steht in jeder Beschreibung.
- **Wireshark** nur in Netzwerken verwenden, in denen du das Mitschneiden erlaubt bekommen hast.

## 🤝 Mitmachen

Fehlt ein Programm, das sich bei dir im Unterricht bewährt hat, oder funktioniert etwas nicht? Dann eröffne ein [Issue](https://github.com/HerrZI/linux-edu-toolbox/issues) oder schicke einen Pull Request.

Viel Spaß beim Ausprobieren und viele Grüße

**HerrZI** 🐧
