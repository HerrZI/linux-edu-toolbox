#!/bin/bash
# =============================================================================
# wireshark.sh
#
# Installiert: Wireshark
#   Schneidet Netzwerkverkehr mit und analysiert ihn.
#
# Beschreibung: wireshark.md
# Aufruf:       bash wireshark.sh   (fragt selbst nach dem sudo-Passwort)
# Das Skript kann gefahrlos mehrfach ausgeführt werden.
# =============================================================================

# Bei einem Fehler sofort abbrechen.
set -euo pipefail

# Damit Wireshark Netzwerkverkehr mitschneiden kann, OHNE als root zu laufen,
# sind außer der Installation drei weitere Dinge nötig (Schritt 1, 3 und 4).

# SCHRITT 1: Die Frage des Pakets vorab beantworten.
# Bei der Installation fragt das Paket "wireshark-common": "Sollen normale
# Benutzer Pakete mitschneiden dürfen?" Die Voreinstellung ist Nein. Hier
# wird die Antwort Ja ("true") vorab hinterlegt, die Frage erscheint dann
# nicht mehr.
echo "wireshark-common wireshark-common/install-setuid boolean true" | sudo debconf-set-selections

# SCHRITT 2: Installieren.
# "-y" beantwortet die Rückfrage "Möchten Sie fortfahren?" mit Ja.
sudo apt install -y wireshark

# SCHRITT 3: Die Antwort aus Schritt 1 anwenden.
# Das Paket legt dabei die Gruppe "wireshark" an und erlaubt deren
# Mitgliedern, das Mitschneide-Programm /usr/bin/dumpcap zu starten.
# Dieser Befehl ist nötig, falls Wireshark schon vorher installiert war und
# die Frage damals mit Nein beantwortet wurde. Sonst schadet er nicht.
# ("DEBIAN_FRONTEND=noninteractive" = ohne Rückfrage die hinterlegte Antwort
# verwenden.)
sudo DEBIAN_FRONTEND=noninteractive dpkg-reconfigure wireshark-common

# SCHRITT 4: Den angemeldeten Benutzer in die Gruppe "wireshark" aufnehmen.
#   usermod -aG GRUPPE BENUTZER   fügt den Benutzer zur Gruppe hinzu
#   $USER                         ist der Name des angemeldeten Benutzers
# (Ist der Benutzer schon in der Gruppe, ändert der Befehl nichts.)
sudo usermod -aG wireshark "$USER"

echo
# Hinweis zum Neustart: Ab- und wieder Anmelden reicht unter GNOME meist
# nicht. Die Sitzung wird von "systemd --user" gestartet; dieser Dienst läuft
# beim Abmelden weiter, solange noch ein Programm des Benutzers offen ist, und
# behält die alten Gruppen.
echo "HINWEIS: Die Gruppe \"wireshark\" gilt für $USER erst nach einem"
echo "Neustart des Rechners (Abmelden reicht meist nicht)."
echo "Sofort testen ohne Neustart: sg wireshark -c wireshark"
