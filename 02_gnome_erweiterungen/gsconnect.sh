#!/bin/bash
# =============================================================================
# gsconnect.sh
#
# Installiert die GNOME-Erweiterung: GSConnect
#   Verbindet den Rechner mit einem Android-Handy über die App „KDE
#   Connect“: Dateien senden, Benachrichtigungen am Rechner sehen,
#   gemeinsame Zwischenablage.
#
# Kennung: gsconnect@andyholmes.github.io
# Zustand: wird eingeschaltet
#
# Beschreibung: gsconnect.md
# Aufruf:       bash gsconnect.sh
#               OHNE sudo, in einem Terminal auf dem Desktop
# Danach einmal ab- und wieder anmelden.
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Die eindeutige Kennung der Erweiterung.
KENNUNG="gsconnect@andyholmes.github.io"

# SCHRITT 1: Prüfen.
# Nicht als root starten, sonst landet die Erweiterung beim Benutzer root.
# ($EUID ist die Nummer des Benutzers, 0 bedeutet root.)
if [ "$EUID" -eq 0 ]; then
    echo "ABBRUCH: Bitte OHNE sudo starten."
    exit 1
fi

# curl wird zum Herunterladen gebraucht.
# ("command -v NAME" ist wahr, wenn es den Befehl NAME gibt.)
if ! command -v curl > /dev/null; then
    echo "ABBRUCH: Der Befehl \"curl\" fehlt. Nachinstallieren mit: sudo apt install curl"
    exit 1
fi

# SCHRITT 2: Herunterladen.
# Die Hauptversion von GNOME ermitteln, z. B. "50". "gnome-shell --version"
# gibt z. B. "GNOME Shell 50.1" aus. "cut" nimmt erst das dritte Wort
# ("50.1") und davon den Teil vor dem Punkt ("50").
GNOME_VERSION="$(gnome-shell --version | cut -d' ' -f3 | cut -d. -f1)"

# Die ZIP-Datei in eine temporäre Datei laden. Die Seite sucht dabei die
# Version der Erweiterung heraus, die zu diesem GNOME passt.
#   -f = bei Fehler abbrechen, -sS = nur Fehler anzeigen,
#   -L = Weiterleitungen folgen, -o DATEI = unter diesem Namen speichern
ZIP="$(mktemp --suffix=.zip)"
curl -fsSL -o "$ZIP" \
    "https://extensions.gnome.org/download-extension/$KENNUNG.shell-extension.zip?shell_version=$GNOME_VERSION"

# SCHRITT 3: Installieren.
# Entpackt die Erweiterung nach ~/.local/share/gnome-shell/extensions/.
# "--force" ersetzt eine schon vorhandene Version.
gnome-extensions install --force "$ZIP"
rm -f "$ZIP"

# SCHRITT 4: Einschalten.
# GNOME merkt sich die eingeschalteten Erweiterungen in einer Einstellung.
# Sie ist eine Liste und sieht so aus:
#     ['erste@kennung', 'zweite@kennung']     oder, wenn leer:   @as []
# Die Kennung wird hinten an diese Liste angehängt.
# ("gnome-extensions enable" geht hier nicht, weil GNOME neue Erweiterungen
# erst nach dem nächsten Anmelden kennt.)
LISTE="$(gsettings get org.gnome.shell enabled-extensions)"
case "$LISTE" in
    *"'$KENNUNG'"*)   # steht schon drin: nichts tun
        ;;
    "@as []")         # Liste ist leer: neue Liste mit nur diesem Eintrag
        gsettings set org.gnome.shell enabled-extensions "['$KENNUNG']" ;;
    *)                # sonst: "]" am Ende abschneiden, Eintrag anhängen, "]" wieder dran
        gsettings set org.gnome.shell enabled-extensions "${LISTE%]}, '$KENNUNG']" ;;
esac

echo "Installiert und eingeschaltet: $KENNUNG"
echo "Wirksam nach dem nächsten Ab- und Anmelden."
