#!/bin/bash
# =============================================================================
# alle_installieren.sh
#
# Startet nacheinander alle Installationsskripte dieses Ordners:
#   1. zuerst extension-manager.sh (das Programm zum Verwalten)
#   2. danach alle anderen .sh-Dateien, also die einzelnen Erweiterungen
#
# AUFRUF (in einem Terminal auf dem Desktop):
#   bash alle_installieren.sh
#
#   NICHT mit "sudo bash ..." starten. Nach dem sudo-Passwort wird nur für
#   den Extension Manager gefragt.
#
# DANACH einmal ab- und wieder anmelden. Erst dann lädt GNOME die
# Erweiterungen.
#
# HINWEISE
#   - Das Skript kann gefahrlos mehrfach ausgeführt werden.
#   - Eine neue Erweiterung muss hier nicht eingetragen werden: Jede
#     .sh-Datei in diesem Ordner wird automatisch mit ausgeführt.
#   - Eine Erweiterung auslassen: ihre .sh-Datei umbenennen (z. B. in
#     "NAME.sh.aus") oder aus dem Ordner nehmen.
# =============================================================================

# Bei einem Fehler in diesem Skript selbst sofort abbrechen.
set -euo pipefail

# Nicht als root starten, sonst landen die Erweiterungen beim Benutzer root.
# ($EUID ist die Nummer des Benutzers, 0 bedeutet root.)
if [ "$EUID" -eq 0 ]; then
    echo "ABBRUCH: Bitte OHNE sudo starten."
    exit 1
fi

# In den Ordner wechseln, in dem dieses Skript liegt. Dann reichen unten
# die reinen Dateinamen.
cd "$(dirname "$0")"

# Hier werden die Namen der Skripte gesammelt, die nicht geklappt haben.
FEHLER=""


# -----------------------------------------------------------------------------
# SCHRITT 1: Zuerst den Extension Manager installieren
# -----------------------------------------------------------------------------

echo
echo "--- extension-manager.sh ---"

# Klappt das Skript nicht, wird sein Name gemerkt. Danach geht es trotzdem
# weiter: Die Erweiterungen lassen sich auch ohne das Programm installieren.
if ! bash extension-manager.sh; then
    FEHLER="$FEHLER extension-manager.sh"
fi


# -----------------------------------------------------------------------------
# SCHRITT 2: Danach alle Erweiterungen
# -----------------------------------------------------------------------------

# "*.sh" steht für alle Dateien in diesem Ordner, die auf .sh enden,
# in alphabetischer Reihenfolge.
for SKRIPT in *.sh; do

    # Zwei Dateien überspringen: den Extension Manager (ist schon oben
    # gelaufen) und dieses Skript selbst.
    if [ "$SKRIPT" = "extension-manager.sh" ] || [ "$SKRIPT" = "alle_installieren.sh" ]; then
        continue
    fi

    echo
    echo "--- $SKRIPT ---"

    # Klappt ein Skript nicht, wird sein Name gemerkt. Danach geht es
    # trotzdem mit dem nächsten weiter.
    if ! bash "$SKRIPT"; then
        FEHLER="$FEHLER $SKRIPT"
    fi
done


# -----------------------------------------------------------------------------
# SCHRITT 3: Zusammenfassung
# -----------------------------------------------------------------------------

echo
echo "============================================================"
if [ -z "$FEHLER" ]; then
    echo "FERTIG: Alles wurde installiert."
    echo "Jetzt einmal ab- und wieder anmelden."
else
    echo "FERTIG, aber diese Skripte hatten einen Fehler:"
    echo "   $FEHLER"
    echo "Diese Skripte einzeln noch einmal starten, z. B.: bash caffeine.sh"
    echo "Danach einmal ab- und wieder anmelden."
    exit 1
fi
