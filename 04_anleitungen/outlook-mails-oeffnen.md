# Outlook-Mails öffnen: `.msg` in `.eml` umwandeln

Diese Anleitung zeigt zwei Werkzeuge für das Terminal:

1. [`.msg`-Dateien mit `msgconvert` umwandeln](#1-msg-dateien-mit-msgconvert-umwandeln)
2. [E-Mails mit `mblaze` im Terminal anzeigen](#2-e-mails-mit-mblaze-im-terminal-anzeigen)

**Das Problem:** Outlook speichert E-Mails als `.msg`-Dateien. Thunderbird und Evolution können diese Dateien nicht direkt lesen.

**Die Lösung:** Am zuverlässigsten ist die Umwandlung in das offene `.eml`-Format. Die `.eml`-Datei öffnest du anschließend mit Thunderbird oder Evolution.

---

## 1. `.msg`-Dateien mit `msgconvert` umwandeln

### 1.1 Installation

```bash
sudo apt install libemail-outlook-message-perl
```

### 1.2 Dateien umwandeln

```bash
msgconvert nachricht.msg        # erzeugt nachricht.eml
msgconvert *.msg                # alle Dateien im Ordner
```

- Die erzeugten `.eml`-Dateien öffnest du per Doppelklick in Thunderbird.
- Anhänge bleiben in der `.eml`-Datei erhalten.

---

## 2. E-Mails mit `mblaze` im Terminal anzeigen

Mit dem Befehl `mshow` aus dem Paket `mblaze` zeigst du eine Nachricht lesbar im Terminal an.

### 2.1 Installation

```bash
sudo apt install mblaze
```

### 2.2 Nachricht anzeigen

```bash
mshow ./nachricht.eml            # Kopfzeilen und Text anzeigen
mshow -t ./nachricht.eml         # MIME-Teile und Anhänge auflisten
mshow -x ./nachricht.eml         # alle Anhänge extrahieren
```

- Das `./` vor dem Dateinamen ist nötig. Ohne `./` sucht `mshow` die Nachricht nicht als Datei im Ordner und meldet einen Fehler.

### 2.3 `.msg`-Datei umwandeln und direkt anzeigen

Zusammen mit `msgconvert` liest du so auch deine `.msg`-Dateien vollständig im Terminal:

```bash
msgconvert nachricht.msg && mshow ./nachricht.eml
```
