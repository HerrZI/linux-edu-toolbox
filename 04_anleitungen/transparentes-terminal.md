# Transparentes Terminal: Deckkraft (Opacity) von Ptyxis einstellen

Diese Anleitung zeigt, wie du das Terminal Ptyxis unter Ubuntu 26.04 LTS durchsichtig machst.

**Das Problem:** Ptyxis unterstützt Transparenz. Der Regler ist in den Einstellungen allerdings zunächst nicht sichtbar.

**Die Lösung:** Der sicherste Weg führt über die Kommandozeile.

---

## 1. Deckkraft per Befehl setzen

Die Deckkraft wird pro Profil über den Schlüssel `opacity` gesetzt. Für das Standardprofil genügt ein Einzeiler:

```bash
gsettings set org.gnome.Ptyxis.Profile:/org/gnome/Ptyxis/Profiles/$(gsettings get org.gnome.Ptyxis default-profile-uuid | tr -d "'")/ opacity 0.9
```

Möglich sind Werte zwischen `0` und `1`:

| Wert | Wirkung |
|---|---|
| `0` | Völlig durchsichtig. |
| `0.8` | Bereits deutlich durchsichtig. |
| `0.9` | Leichte Transparenz. |
| `1` | Deckend. |

- Mit `opacity 1` stellst du den deckenden Zustand wieder her.
- Die Einstellung bleibt dauerhaft im Profil gespeichert.
