#!/bin/bash
# =============================================================================
# displaylink.sh
#
# Installiert: DisplayLink-Treiber
#   Treiber für Dockingstationen und Bildschirmadapter mit DisplayLink-Technik.
#
# Beschreibung: displaylink.md
# Aufruf:       bash displaylink.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Hilfsprogramme, die für das Einrichten der Paketquelle nötig sind:
#   curl lädt Dateien aus dem Internet, gpg wandelt Schlüssel um,
#   ca-certificates wird für verschlüsselte Verbindungen (https) gebraucht.
sudo apt install -y curl gpg ca-certificates

# Synaptics bietet Schlüssel und Paketquelle zusammen als kleines Paket an.
# Es wird nach /tmp heruntergeladen, installiert und wieder gelöscht. Das
# Paket legt beide Dateien selbst an:
#   /usr/share/keyrings/synaptics-repository-keyring.gpg
#   /etc/apt/sources.list.d/synaptics.list
curl -fsSL https://www.synaptics.com/sites/default/files/Ubuntu/pool/stable/main/all/synaptics-repository-keyring.deb \
    -o /tmp/synaptics-repository-keyring.deb
sudo apt install -y /tmp/synaptics-repository-keyring.deb
rm -f /tmp/synaptics-repository-keyring.deb

# Paketlisten neu laden, damit apt die neue Quelle kennt.
sudo apt update

# TUXEDO-Geräte: evdi per DKMS für den TUXEDO-Kernel bauen.
#   Sonst installiert displaylink-driver einen OEM-Kernel mit fertigem
#   evdi, der auf TUXEDO-Geräten aber nie gebootet wird.
#   Ist evdi-dkms schon installiert, zieht apt keinen OEM-Kernel nach.
KERNEL="$(uname -r)"
if [[ "$KERNEL" == *-tuxedo ]]; then
    # Kernel-Header werden zum Bauen des Moduls benötigt.
    sudo apt install -y "linux-headers-$KERNEL"

    # DKMS baut evdi für alle Kernel mit Headern. Scheitert nur ein
    # älterer Kernel, reicht das Modul für den laufenden Kernel.
    if ! sudo apt install -y evdi-dkms; then
        if [[ "$(dkms status -m evdi -k "$KERNEL")" == *installed* ]]; then
            echo "WARNUNG: evdi fehlt für ältere Kernel. Alte Kernel entfernen,"
            echo "         danach 'sudo dpkg --configure -a' ausführen."
        else
            echo "FEHLER: evdi konnte nicht für $KERNEL gebaut werden." >&2
            exit 1
        fi
    fi

    # Modul testweise laden. Scheitert das, blockiert meist Secure Boot.
    if ! sudo modprobe evdi; then
        echo "FEHLER: evdi lässt sich nicht laden. MOK-Schlüssel registrieren:" >&2
        echo "        sudo mokutil --import /var/lib/shim-signed/mok/MOK.der" >&2
        echo "        Danach neu starten und 'Enroll MOK' wählen." >&2
        exit 1
    fi

    # Sicherheitsprüfung: Würde trotzdem ein OEM-Kernel installiert, abbrechen.
    SIMULATION="$(apt-get -s install displaylink-driver)"
    if grep -q '^Inst .*-oem' <<< "$SIMULATION"; then
        echo "FEHLER: displaylink-driver würde einen OEM-Kernel installieren." >&2
        exit 1
    fi
fi

# Installieren. "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y displaylink-driver