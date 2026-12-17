# Wireshark

Schneidet Netzwerkverkehr mit und analysiert ihn.

- Thema: Netzwerk
- Quelle: apt (Ubuntu)
- Paket: `wireshark`

## Installation

```bash
echo "wireshark-common wireshark-common/install-setuid boolean true" | sudo debconf-set-selections
sudo apt install -y wireshark
sudo DEBIAN_FRONTEND=noninteractive dpkg-reconfigure wireshark-common
sudo usermod -aG wireshark "$USER"
```

Danach den Rechner neu starten (Abmelden reicht meist nicht, siehe Hinweise).

Oder das Skript ausführen:

```bash
bash wireshark.sh
```

## Hinweise

Damit Wireshark ohne root-Rechte mitschneiden kann, reicht die Installation allein nicht. Die vier Befehle oben bedeuten:

1. Die Frage des Pakets „Sollen normale Benutzer Pakete mitschneiden dürfen?“ vorab mit Ja beantworten (Voreinstellung wäre Nein).
2. Wireshark installieren.
3. Die Antwort anwenden: Das Paket legt die Gruppe `wireshark` an und erlaubt ihren Mitgliedern, das Mitschneide-Programm `/usr/bin/dumpcap` zu starten.
4. Den angemeldeten Benutzer in die Gruppe `wireshark` aufnehmen.

- Die Gruppe gilt erst nach einem Neustart. Ab- und wieder Anmelden reicht unter GNOME meist nicht: Die Sitzung wird von einem Hintergrunddienst (`systemd --user`) gestartet, der beim Abmelden weiterläuft, solange noch ein Programm des Benutzers offen ist, und der die alten Gruppen behält. Prüfen mit `id -nG` (dort muss `wireshark` stehen).
- Ohne Neustart sofort testen: `sg wireshark -c wireshark` startet Wireshark mit der neuen Gruppe.
- Fehlt die Gruppe, zeigt Wireshark keine Netzwerkschnittstellen an und meldet „Sie haben keine Berechtigung zum mitschneide auf der lokalen Schnittstelle“ (englisch: „Permission denied“).
- Rückgängig: `sudo gpasswd -d "$USER" wireshark` (Benutzer aus der Gruppe nehmen), `sudo dpkg-reconfigure wireshark-common` und Nein wählen.
