#!/bin/bash
# =============================================================================
# alle_installieren.sh
#
# Startet nacheinander alle Installationsskripte:
#   - alle .sh-Dateien direkt in diesem Ordner (außer diesem Skript selbst)
#   - alle .sh-Dateien in den Themenordnern eine Ebene darunter
#
# AUFRUF:
#   bash alle_installieren.sh
#   NICHT mit "sudo bash ..." starten. Die Skripte fragen selbst nach dem
#   sudo-Passwort. Dauert die Installation länger, kann die Frage mehrmals
#   kommen.
#
# HINWEISE
#   - Ein neues Programm muss hier nicht eingetragen werden: Jede .sh-Datei
#     in einem Themenordner wird automatisch mit ausgeführt. Das gilt auch
#     für neue Themenordner.
#   - Ein Programm auslassen: seine .sh-Datei umbenennen (z. B. in
#     "NAME.sh.aus") oder aus dem Ordner nehmen.
#   - Bei manchen Programmen muss unterwegs eine Lizenz bestätigt werden.
#   - Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler in diesem Skript selbst sofort abbrechen.
set -euo pipefail

# Nicht als root starten, sonst landen Einstellungen und Erweiterungen beim
# Benutzer root. ($EUID ist die Nummer des Benutzers, 0 bedeutet root.)
if [ "$EUID" -eq 0 ]; then
    echo "ABBRUCH: Bitte OHNE sudo starten."
    exit 1
fi

# In den Ordner wechseln, in dem dieses Skript liegt.
cd "$(dirname "$(readlink -f "$0")")"

# -----------------------------------------------------------------------------
# SCHRITT 1: Alle Skripte suchen
# -----------------------------------------------------------------------------
# find sucht in diesem Ordner und eine Ebene darunter ("-maxdepth 2").
#   -printf '%P\n'   gibt den Pfad ohne das führende "./" aus
# sed schneidet die Endung .sh ab, danach wird alphabetisch sortiert. Ohne
# Endung steht "vscode" vor "vscode-erweiterungen": Ein Programm kommt damit
# immer vor seinen Zusätzen, deren Name mit demselben Wort beginnt.
# mapfile speichert die Zeilen als Liste in SKRIPTE.
mapfile -t SKRIPTE < <(
    find . -maxdepth 2 -type f -name '*.sh' ! -path './alle_installieren.sh' -printf '%P\n' \
        | sed 's/\.sh$//' \
        | LC_ALL=C sort
)

# ${#SKRIPTE[@]} ist die Anzahl der Einträge in der Liste.
ANZAHL="${#SKRIPTE[@]}"
if [ "$ANZAHL" -eq 0 ]; then
    echo "Keine Installationsskripte gefunden."
    exit 1
fi
echo "$ANZAHL Installationsskripte gefunden."

# -----------------------------------------------------------------------------
# SCHRITT 2: Alle Skripte nacheinander starten
# -----------------------------------------------------------------------------
# Hier werden die Skripte gesammelt, die nicht geklappt haben.
FEHLER=()
NUMMER=0

for NAME in "${SKRIPTE[@]}"; do
    NUMMER=$((NUMMER + 1))
    echo
    echo "--- [$NUMMER/$ANZAHL] $NAME.sh ---"

    # Klappt ein Skript nicht, wird sein Name gemerkt. Danach geht es
    # trotzdem mit dem nächsten weiter.
    if ! bash "$NAME.sh"; then
        FEHLER+=("$NAME.sh")
    fi
done

# -----------------------------------------------------------------------------
# SCHRITT 3: Zusammenfassung
# -----------------------------------------------------------------------------
echo
echo "============================================================"
if [ "${#FEHLER[@]}" -eq 0 ]; then
    echo "FERTIG: Alles wurde installiert."
    echo "Jetzt den Rechner einmal neu starten."
else
    echo "FERTIG, aber diese Skripte hatten einen Fehler:"
    printf '    %s\n' "${FEHLER[@]}"
    echo "Meldungen oben nachlesen und diese Skripte einzeln noch einmal"
    echo "starten, z. B.: bash ${FEHLER[0]}"
    echo "Danach den Rechner einmal neu starten."
    exit 1
fi
