# Thunderbird: Typische Probleme lösen und häufige Anpassungen

Diese Anleitung besteht aus zwei Teilen.

**Teil 1: Typische Probleme**, besonders in Umgebungen mit Microsoft Exchange bzw. Outlook im Web (OWA):

1. [Nicht alle Ordner werden angezeigt](#1-nicht-alle-ordner-werden-angezeigt)
2. [Die Schrift in E-Mails sieht unscharf oder seltsam aus](#2-die-schrift-in-e-mails-sieht-unscharf-oder-seltsam-aus)
3. [Signatur einrichten](#3-signatur-einrichten)
4. [Signatur aus einer vorhandenen E-Mail übernehmen](#4-signatur-aus-einer-vorhandenen-e-mail-übernehmen)
5. [Ungewollte Zeilenumbrüche in versendeten E-Mails](#5-ungewollte-zeilenumbrüche-in-versendeten-e-mails)

**Teil 2: Häufige Anpassungen** an Nachrichtenliste, Rechtschreibprüfung und Adressfeldern:

6. [Kopfzeile der Nachrichtenliste wieder einblenden](#6-kopfzeile-der-nachrichtenliste-wieder-einblenden)
7. [Zwischen Kartenansicht und Tabellenansicht wechseln](#7-zwischen-kartenansicht-und-tabellenansicht-wechseln)
8. [Höhe der Karten verringern](#8-höhe-der-karten-verringern)
9. [Sprache der Rechtschreibprüfung einstellen](#9-sprache-der-rechtschreibprüfung-einstellen)
10. [CC und BCC standardmäßig anzeigen](#10-cc-und-bcc-standardmäßig-anzeigen)

Am Ende stehen eine [Kurzübersicht](#anhang-a-kurzübersicht) aller Wege und die [verwendeten Konfigurationsparameter](#anhang-b-verwendete-konfigurationsparameter).

> **Hinweis:** Die Menübezeichnungen können je nach Thunderbird-Version und Sprache leicht abweichen. Das Hauptmenü öffnest du über das Symbol `≡` oben rechts. Ist die Menüleiste (`Datei`, `Ansicht` …) ausgeblendet, erscheint sie mit der Taste `Alt`.

---

## 1. Nicht alle Ordner werden angezeigt

**Symptom:** Im Webmailer (z. B. Outlook im Web) sind mehr Ordner zu sehen als in Thunderbird.

Die Ursachen sind nach Häufigkeit sortiert.

### 1.1 Nur abonnierte Ordner werden angezeigt (`IMAP`)

Bei `IMAP`-Konten zeigt Thunderbird nur abonnierte Ordner an. Ordner, die im Webmailer neu angelegt wurden, fehlen deshalb oft.

- **Variante A:** Mit der rechten Maustaste auf das Konto klicken → `Abonnieren…` → die fehlenden Ordner anhaken → `OK`.
- **Variante B:** `Konten-Einstellungen` → `Server-Einstellungen` → `Erweitert…` → den Haken bei `Nur abonnierte Ordner anzeigen` entfernen. Danach Thunderbird neu starten.

### 1.2 Die Ordneransicht ist gefiltert

Im Ordnerbereich oben auf `⋯` klicken → `Ordnermodi` → `Alle Ordner` aktivieren. Steht der Modus z. B. auf `Favoriten` oder `Ungelesen`, siehst du nur einen Teil der Ordner.

### 1.3 Die fehlenden Ordner sind keine Mail-Ordner

Im Webmailer erscheinen auch `Kalender`, `Kontakte`, `Aufgaben` und `Notizen`. Über `IMAP` gibt Exchange diese Ordner nicht weiter. Auch die native Exchange-Anbindung von Thunderbird (siehe [1.7](#17-tipp-native-exchange-anbindung-ews)) war bei ihrer Einführung auf E-Mail beschränkt.

### 1.4 Die Ordner gehören nicht zum eigenen Postfach

Der Webmailer blendet zusätzlich Inhalte ein, die nicht zum eigenen Postfach gehören:

- das Online-Archiv,
- freigegebene Postfächer (z. B. ein Team- oder Funktionspostfach),
- Microsoft-365-Gruppen und öffentliche Ordner.

Thunderbird zeigt diese nicht automatisch an. Ein freigegebenes Postfach musst du als eigenes Konto einrichten. Das Online-Archiv ist über `IMAP` nicht erreichbar.

### 1.5 Ordner sind da, aber ihr Inhalt fehlt

- **Offline-Synchronisation:** Unter `Konten-Einstellungen` → `Synchronisation & Speicherplatz` → `Erweitert…` legst du fest, welche Ordner offline gehalten werden.
- **Ordner reparieren:** Mit der rechten Maustaste auf den Ordner klicken → `Eigenschaften` → `Reparieren`.

### 1.6 Falsches `IMAP-Server-Verzeichnis`

Unter `Konten-Einstellungen` → `Server-Einstellungen` → `Erweitert…` sollte das Feld `IMAP-Server-Verzeichnis` normalerweise leer sein.

### 1.7 Tipp: Native Exchange-Anbindung (`EWS`)

Seit Version 145 kann Thunderbird Exchange-Konten direkt über `EWS` (Exchange Web Services) einbinden, ohne Add-on. Läuft das Konto noch über `IMAP`, kann es sich lohnen, es als Exchange-Konto neu einzurichten. Dann synchronisiert Thunderbird die vollständige Ordnerliste und kann Ordner lokal und auf dem Server verwalten.

---

## 2. Die Schrift in E-Mails sieht unscharf oder seltsam aus

**Erste Diagnose:** Betrifft das alle E-Mails oder nur solche, die mit Outlook bzw. Outlook im Web geschrieben wurden? Sind nur Outlook-Mails betroffen, ist fast sicher [2.1](#21-die-schriftart-des-absenders-fehlt) die Ursache.

### 2.1 Die Schriftart des Absenders fehlt

Outlook formatiert E-Mails standardmäßig in `Aptos` (früher `Calibri`). Ist diese Schrift auf dem eigenen Rechner nicht installiert, setzt Thunderbird eine Ersatzschrift ein, und die sieht oft schlechter aus.

**Lösung:** Thunderbird immer die eigene Schrift verwenden lassen:

1. `Einstellungen` → `Allgemein` → `Schriftarten & Farben` → `Erweitert…` öffnen.
2. Eine gut lesbare Schrift wählen, z. B. `Segoe UI`, `Arial` oder unter Linux `Noto Sans`.
3. Den Haken bei der Option entfernen, mit der Nachrichten eigene Schriftarten verwenden dürfen.

**Alternative:** Unter `Ansicht` → `Nachrichteninhalt` → `Reiner Text` werden alle E-Mails in der eigenen Schrift angezeigt. Dabei gehen allerdings Formatierungen und Bilder verloren.

### 2.2 Der Zoom steht nicht auf 100 %

Mit `Strg` + `0` setzt du den Zoom zurück. Bei krummen Zoomstufen wird Text oft unscharf.

### 2.3 Die Hardwarebeschleunigung macht Probleme

`Einstellungen` → `Allgemein` → `Leistung` → den Haken bei `Hardwarebeschleunigung verwenden, wenn verfügbar` entfernen und Thunderbird neu starten.

### 2.4 Die Kantenglättung des Systems passt nicht

- **Windows:** `cttune` starten (ClearType-Text anpassen) und die Anzeigeskalierung prüfen.
- **Linux (GNOME):** In `GNOME Tweaks` → `Schriften` die `Kantenglättung` auf `Subpixel` und das `Hinting` auf `Leicht` stellen.

---

## 3. Signatur einrichten

Die Fußzeile einer E-Mail heißt in Thunderbird **Signatur**. Sie wird pro Konto (genauer: pro Identität) eingerichtet. Bei mehreren Konten richtest du für jedes Konto eine eigene Signatur ein.

### 3.1 Einfache Signatur

1. `≡` → `Konten-Einstellungen` öffnen.
2. Links auf den **Kontonamen** klicken (die oberste Zeile mit der E-Mail-Adresse).
3. Den Text in das Feld `Signaturtext` eingeben.
4. Mit `OK` speichern. Ab jetzt steht die Signatur automatisch in jeder neuen E-Mail.

### 3.2 Formatierte Signatur (HTML)

Setze im selben Dialog den Haken bei `HTML verwenden`. Dann kannst du im `Signaturtext` HTML-Tags verwenden:

```html
<b>Vorname Nachname</b><br>
Funktion<br>
Organisation<br>
<a href="https://www.example.com">www.example.com</a>
```

### 3.3 Signatur aus einer Datei

Für umfangreichere Signaturen (z. B. mit Logo) ist eine eigene Datei praktischer:

1. Den Haken bei `Stattdessen eine Datei als Signatur anhängen` setzen.
2. Eine `.html`-, `.txt`- oder Bilddatei auswählen.

Wie du eine solche Datei aus einer vorhandenen E-Mail erzeugst, steht in [Abschnitt 4](#4-signatur-aus-einer-vorhandenen-e-mail-übernehmen).

### 3.4 Signatur in Antworten und Weiterleitungen

Standardmäßig steht die Signatur ganz unten, also unter der zitierten Nachricht. So setzt du sie über das Zitat:

1. `≡` → `Konten-Einstellungen` öffnen.
2. Beim gewünschten Konto den Bereich `Verfassen & Adressieren` wählen.
3. Bei `Beim Antworten Originalnachricht automatisch zitieren` die Option `Antwort über dem Zitat beginnen` auswählen.
4. Bei `Signatur platzieren` die Option `unter meiner Antwort (über dem Zitat)` einstellen.

- Im selben Bereich legst du fest, ob die Signatur auch in Antworten und Weiterleitungen eingefügt wird.
- Die Einstellung gilt nur für das jeweilige Konto.
- Die Änderung wirkt erst bei neu begonnenen Antworten.

### 3.5 Trennlinie `-- ` vor der Signatur entfernen

Thunderbird setzt vor die Signatur automatisch die Zeile `-- ` (zwei Striche und ein Leerzeichen), den Signaturtrenner. Er lässt sich nur über die erweiterte Konfiguration abschalten:

1. `≡` → `Einstellungen` → `Allgemein` öffnen und ganz nach unten scrollen.
2. Auf `Konfiguration bearbeiten…` klicken.
3. Im Suchfeld `mail.identity.default.suppress_signature_separator` eingeben.
4. Den Wert per Doppelklick auf `true` stellen.

- Die Einstellung gilt für alle Konten und wirkt bei neu geöffneten Fenstern zum Verfassen.
- Für ein einzelnes Konto verwendest du `mail.identity.idN.suppress_signature_separator`, wobei `idN` für die jeweilige Identität steht (z. B. `id1`). Gibt es den Eintrag nicht, lege ihn als `Boolean` mit dem Wert `true` an.
- Viele Mailprogramme erkennen die Signatur am Trenner und entfernen sie beim Antworten aus dem Zitat. Ohne Trenner entfällt das.

---

## 4. Signatur aus einer vorhandenen E-Mail übernehmen

**Anwendungsfall:** Du hast bisher mit Outlook gearbeitet und möchtest deine dortige Signatur (mit Logo, Icons und Links) in Thunderbird weiterverwenden.

**Das Problem:** In einer verschickten E-Mail sind Bilder nur über `cid:`-Verweise auf Anhänge derselben E-Mail eingebunden. Kopiert man den HTML-Code heraus, fehlen die Bilder. Außerdem enthält Outlook-HTML viel überflüssigen Code.

**Die Lösung:** Die Bilder werden als `data`-URIs (Base64) direkt in die HTML-Datei eingebettet. Die Datei braucht dann keine zusätzlichen Bilddateien.

### Schritt 1: E-Mail als `.eml`-Datei speichern

Eine E-Mail mit der gewünschten Signatur in Thunderbird öffnen → `Datei` → `Speichern unter` → `Datei…` → als `.eml` speichern.

### Schritt 2: HTML mit eingebetteten Bildern erzeugen

Das folgende Python-Skript (Python 3, nur Standardbibliothek) liest die `.eml`-Datei und:

- schreibt den HTML-Teil der E-Mail in eine Datei,
- ersetzt alle `cid:`-Verweise durch eingebettete `data`-URIs,
- speichert die Bilder zusätzlich im Unterordner `bilder`,
- passt die Zeichensatz-Angabe an, damit Umlaute korrekt dargestellt werden.

Speichere es als `eml_zu_html.py`:

```python
#!/usr/bin/env python3
"""HTML-Teil einer .eml-Datei extrahieren und eingebettete Bilder (cid:) als data-URIs einbetten."""
import base64
import re
import sys
from pathlib import Path
from email import policy
from email.parser import BytesParser

if len(sys.argv) != 3:
    sys.exit("Aufruf: python3 eml_zu_html.py <eingabe.eml> <ausgabe.html>")

eingabe, ausgabe = Path(sys.argv[1]), Path(sys.argv[2])
bilder_ordner = ausgabe.parent / "bilder"
bilder_ordner.mkdir(exist_ok=True)

with eingabe.open("rb") as f:
    msg = BytesParser(policy=policy.default).parse(f)

html = None
bilder = {}
for part in msg.walk():
    typ = part.get_content_type()
    if typ == "text/html" and html is None:
        html = part.get_content()
    elif typ.startswith("image/") and part.get("Content-ID"):
        cid = part.get("Content-ID").strip("<>")
        daten = part.get_payload(decode=True)
        name = part.get_filename() or cid.replace("@", "_")
        (bilder_ordner / name).write_bytes(daten)
        bilder[cid] = f"data:{typ};base64,{base64.b64encode(daten).decode('ascii')}"

if html is None:
    sys.exit("Kein HTML-Teil in der E-Mail gefunden.")

for cid, uri in bilder.items():
    html = html.replace(f"cid:{cid}", uri)

# Zeichensatz-Angabe an die UTF-8-Ausgabe anpassen
html = re.sub(r"charset=[\"']?[\w-]+", "charset=utf-8", html, flags=re.IGNORECASE)

ausgabe.write_text(html, encoding="utf-8")
print(f"{len(bilder)} Bild(er) eingebettet und in '{bilder_ordner}' gespeichert.")
print(f"Ausgabe: {ausgabe}")
```

Aufruf:

```bash
python3 eml_zu_html.py meine_mail.eml signatur.html
```

### Schritt 3: HTML bereinigen

`signatur.html` in einem Texteditor öffnen und:

- alles löschen, was nicht zur Signatur gehört (Anrede, Text, Grußformel),
- Outlook-spezifischen Code entfernen:
  - bedingte Kommentare wie `<!--[if gte mso 9]> … <![endif]-->`,
  - leere, ineinander verschachtelte Tabellen,
  - Elemente mit `display:none`,
  - Stilangaben, die mit `mso-` beginnen,
  - Tags wie `<o:p>…</o:p>`.

### Schritt 4: Bildgrößen prüfen

Logos aus Outlook-Signaturen sind oft mehrere tausend Pixel breit, werden aber nur klein angezeigt. Das bläht jede E-Mail unnötig auf.

- Prüfe die Bilder im Ordner `bilder` und verkleinere zu große Bilder mit einem Bildbearbeitungsprogramm auf etwa die **doppelte Anzeigegröße**. So bleiben sie auch auf hochauflösenden Bildschirmen scharf.
- Erzeuge für das verkleinerte Bild einen neuen `data`-URI und ersetze damit den alten im `src`-Attribut:

```bash
python3 -c "import base64,sys; print('data:image/png;base64,' + base64.b64encode(open(sys.argv[1],'rb').read()).decode())" bilder/logo.png
```

### Schritt 5: Im Browser prüfen

`signatur.html` per Doppelklick im Browser öffnen und kontrollieren, ob Bilder, Links und Umlaute stimmen.

### Schritt 6: In Thunderbird einbinden

1. `Konten-Einstellungen` → auf den Kontonamen klicken.
2. Den Haken bei `Stattdessen eine Datei als Signatur anhängen` setzen.
3. `signatur.html` auswählen und mit `OK` bestätigen.

### Schritt 7: Testmail schicken

Schicke eine Testmail, am besten an jemanden mit einem anderen Mailprogramm (z. B. Outlook), und prüfe, ob die Bilder beim Empfänger erscheinen.

---

## 5. Ungewollte Zeilenumbrüche in versendeten E-Mails

**Symptom:** Beim Empfänger sind Sätze mitten in der Zeile umgebrochen, obwohl man sie in einem Stück geschrieben hat.

### Ursache

- Thunderbird bricht Textzeilen beim Versand nach **72 Zeichen** um. Das legt die Einstellung `mailnews.wraplength` fest. Der Umbruch ist beim Schreiben nicht sichtbar.
- Die E-Mail wird mit `format=flowed` verschickt. Mailprogramme, die das unterstützen, setzen den Text beim Empfänger wieder zusammen. Viele Programme, z. B. Outlook, unterstützen `format=flowed` aber nicht und zeigen die Umbrüche als feste Zeilenenden.
- **Der eigentliche Haken:** Das betrifft nur E-Mails, die als reiner Text (`Plain Text`) verschickt werden. Thunderbird verschickt eine im HTML-Modus geschriebene E-Mail aber trotzdem als reinen Text, wenn sie keine Formatierung enthält. Schlichte E-Mails ohne Fettdruck, Links oder Bilder sind deshalb betroffen, ohne dass man es merkt.

E-Mails mit einer HTML-Signatur (Bilder, Links) werden in der Regel als HTML verschickt. Eine HTML-Signatur aus [Abschnitt 4](#4-signatur-aus-einer-vorhandenen-e-mail-übernehmen) entschärft das Problem daher meist schon.

### Abhilfe

1. **Immer als HTML senden:** Im Fenster zum Verfassen unter `Optionen` das Sendeformat auf `Nur HTML` stellen. In den `Einstellungen` unter `Verfassen` lässt sich das auch als Standard festlegen.
2. **Den festen Umbruch abschalten:**
   1. `Einstellungen` → `Allgemein` → `Konfiguration bearbeiten…` öffnen.
   2. `mailnews.wraplength` auf `0` setzen.
   3. Danach bricht der Text nur noch im Fenster beim Schreiben um. In der verschickten E-Mail stehen keine festen Umbrüche nach 72 Zeichen mehr.

Am besten machst du beides: Punkt 1 behebt die Ursache, Punkt 2 fängt E-Mails ab, die trotzdem als reiner Text verschickt werden.

---

## 6. Kopfzeile der Nachrichtenliste wieder einblenden

Die Leiste über der Nachrichtenliste (dort steht z. B. „Posteingang“) heißt **Kopfzeile der Nachrichtenliste**.

1. Die Taste `Alt` drücken, damit die Menüleiste erscheint.
2. `Ansicht` → `Fensterlayout` öffnen.
3. Den Haken bei `Kopfzeile der Nachrichtenliste` setzen.

- Derselbe Weg führt über `≡` → `Ansicht` → `Fensterlayout`.
- Im selben Untermenü steht auch der Eintrag für die Kopfzeile der Ordneransicht.

---

## 7. Zwischen Kartenansicht und Tabellenansicht wechseln

Die Nachrichtenliste kennt zwei Darstellungen: die **Kartenansicht** und die **Tabellenansicht**.

1. In der Kopfzeile der Nachrichtenliste ganz rechts auf das Symbol `Anzeigeoptionen der Nachrichtenliste` klicken.
2. `Kartenansicht` oder `Tabellenansicht` auswählen.

- Voraussetzung ist die eingeblendete Kopfzeile der Nachrichtenliste (siehe [Abschnitt 6](#6-kopfzeile-der-nachrichtenliste-wieder-einblenden)).
- Die Umstellung gilt für den gerade geöffneten Ordner.
- Im selben Menü lassen sich Sortierung und Gruppierung ändern.
- In neueren Versionen lässt sich die Darstellung unter `Einstellungen` → `Erscheinungsbild` als Standard für alle Ordner festlegen.

---

## 8. Höhe der Karten verringern

Die Karten lassen sich an mehreren Stellen flacher darstellen.

| Einstellung | Weg | Wirkung |
|---|---|---|
| Dichte | `Ansicht` → `Dichte` → `Kompakt` | Kleinere Abstände in der gesamten Oberfläche. |
| Zeilenanzahl der Karten | `Einstellungen` → `Erscheinungsbild` | Zwei statt drei Zeilen je Karte, die Textvorschau entfällt. |
| Schriftgröße | `Ansicht` → `Schriftgröße` | Verkleinert die gesamte Darstellung. |

- Die Einstellung der Zeilenanzahl ist nur in neueren Versionen vorhanden.
- Reicht das nicht aus, zeigt die Tabellenansicht jede Nachricht in nur einer Zeile an (siehe [Abschnitt 7](#7-zwischen-kartenansicht-und-tabellenansicht-wechseln)).

---

## 9. Sprache der Rechtschreibprüfung einstellen

**Symptom:** Deutsche Wörter werden unterkringelt. Dann arbeitet die Rechtschreibprüfung mit einem anderen Wörterbuch (meist Englisch). Die Sprache der Oberfläche ist davon unabhängig.

### 9.1 Standard-Wörterbuch festlegen

1. `≡` → `Einstellungen` → `Verfassen` öffnen.
2. Im Abschnitt `Rechtschreibung` bei `Sprache` den Eintrag `Deutsch (Deutschland)` auswählen.
3. Fehlt der Eintrag, über `Weitere Wörterbücher hinzufügen` das deutsche Wörterbuch als Add-on installieren und anschließend auswählen.

### 9.2 Im Fenster zum Verfassen umstellen

- Mit der rechten Maustaste in den Nachrichtentext klicken → `Sprachen` → `Deutsch` anhaken.
- Alternativ die Sprachanzeige unten rechts in der Statusleiste des Fensters anklicken.
- Es können mehrere Sprachen gleichzeitig aktiv sein, z. B. Deutsch und Englisch.

Die Änderung im Fenster zum Verfassen gilt nur für die aktuelle Nachricht, die Einstellung aus [9.1](#91-standard-wörterbuch-festlegen) für alle neuen Nachrichten.

---

## 10. CC und BCC standardmäßig anzeigen

Die Zeilen für CC und BCC lassen sich pro Konto dauerhaft einblenden.

1. `≡` → `Konten-Einstellungen` öffnen.
2. Beim gewünschten Konto den Bereich `Kopien & Ordner` wählen.
3. Die Haken bei `Kopie (CC) an diese E-Mail-Adressen` und `Blindkopie (BCC) an diese E-Mail-Adressen` setzen.
4. Die Adressfelder dahinter **leer lassen**.

- Beide Zeilen erscheinen danach automatisch in jedem neuen Fenster zum Verfassen.
- Die Einstellung gilt pro Konto und ist bei mehreren Konten einzeln zu setzen.
- Eine eingetragene Adresse erhält automatisch jede Nachricht als Kopie, daher die Felder leer lassen.

Nur für die aktuelle Nachricht blendest du die Zeilen per Tastatur ein:

| Tastenkombination | Wirkung |
|---|---|
| `Strg` + `Umschalt` + `C` | Zeile für CC einblenden. |
| `Strg` + `Umschalt` + `B` | Zeile für BCC einblenden. |

---

## Anhang A: Kurzübersicht

| Ziel | Weg | Abschnitt |
|---|---|---|
| Fehlende Ordner abonnieren | Rechtsklick auf das Konto → `Abonnieren…` | [1.1](#11-nur-abonnierte-ordner-werden-angezeigt-imap) |
| Alle Ordner anzeigen | Ordnerbereich `⋯` → `Ordnermodi` → `Alle Ordner` | [1.2](#12-die-ordneransicht-ist-gefiltert) |
| Eigene Schrift für alle E-Mails | `Einstellungen` → `Allgemein` → `Schriftarten & Farben` → `Erweitert…` | [2.1](#21-die-schriftart-des-absenders-fehlt) |
| Signatur einrichten | `Konten-Einstellungen` → Kontoname → `Signaturtext` | [3.1](#31-einfache-signatur) |
| Signatur über dem Zitat | `Konten-Einstellungen` → `Verfassen & Adressieren` | [3.4](#34-signatur-in-antworten-und-weiterleitungen) |
| Signaturtrenner abschalten | `Konfiguration bearbeiten…` → `mail.identity.default.suppress_signature_separator` | [3.5](#35-trennlinie-----vor-der-signatur-entfernen) |
| Immer als HTML senden | Fenster zum Verfassen → `Optionen` → Sendeformat `Nur HTML` | [5](#5-ungewollte-zeilenumbrüche-in-versendeten-e-mails) |
| Festen Zeilenumbruch abschalten | `Konfiguration bearbeiten…` → `mailnews.wraplength` | [5](#5-ungewollte-zeilenumbrüche-in-versendeten-e-mails) |
| Kopfzeile der Nachrichtenliste einblenden | `Ansicht` → `Fensterlayout` | [6](#6-kopfzeile-der-nachrichtenliste-wieder-einblenden) |
| Kartenansicht oder Tabellenansicht wählen | Symbol `Anzeigeoptionen der Nachrichtenliste` in der Kopfzeile | [7](#7-zwischen-kartenansicht-und-tabellenansicht-wechseln) |
| Karten flacher darstellen | `Ansicht` → `Dichte` → `Kompakt` | [8](#8-höhe-der-karten-verringern) |
| Wörterbuch auf Deutsch stellen | `Einstellungen` → `Verfassen` → `Rechtschreibung` | [9](#9-sprache-der-rechtschreibprüfung-einstellen) |
| CC und BCC dauerhaft anzeigen | `Konten-Einstellungen` → `Kopien & Ordner` | [10](#10-cc-und-bcc-standardmäßig-anzeigen) |

## Anhang B: Verwendete Konfigurationsparameter

Diese Parameter änderst du unter `Einstellungen` → `Allgemein` → `Konfiguration bearbeiten…`.

| Parameter | Standardwert | Empfohlener Wert | Wirkung |
|---|---|---|---|
| `mailnews.wraplength` | `72` | `0` | Fester Zeilenumbruch beim Versand von Text-E-Mails; `0` schaltet ihn ab. |
| `mail.identity.default.suppress_signature_separator` | `false` | `true` | Unterdrückt die Trennlinie `-- ` vor der Signatur für alle Konten. |
| `mail.identity.idN.suppress_signature_separator` | nicht gesetzt | `true` | Wie oben, aber nur für eine Identität (`N` = Nummer der Identität). |
