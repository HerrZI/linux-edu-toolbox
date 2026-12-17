# DisplayLink-Treiber

Treiber für Dockingstationen und Bildschirmadapter mit DisplayLink-Technik.

- Thema: Hardware
- Quelle: apt (Fremdquelle)
- Paket: `displaylink-driver`

## Installation

```bash
sudo apt install -y curl gpg ca-certificates

curl -fsSL https://www.synaptics.com/sites/default/files/Ubuntu/pool/stable/main/all/synaptics-repository-keyring.deb \
    -o /tmp/synaptics-repository-keyring.deb
sudo apt install -y /tmp/synaptics-repository-keyring.deb
rm -f /tmp/synaptics-repository-keyring.deb

sudo apt update

sudo apt install -y displaylink-driver
```

Oder das Skript ausführen:

```bash
bash displaylink.sh
```

## Hinweise

- Das Programm kommt nicht von Ubuntu, sondern direkt vom Hersteller Synaptics (Fremdquelle). Das Skript richtet Schlüssel und Paketquelle selbst ein.
- Baut bei der Installation Kernel-Treiber und braucht dafür DKMS.
