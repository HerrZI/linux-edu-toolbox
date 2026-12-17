# Docker

Führt Programme in Containern aus. Docker Compose startet mehrere Container zusammen.

- Thema: Virtualisierung und Container
- Quelle: apt (Ubuntu)

## Pakete

Diese Pakete gehören zusammen und werden gemeinsam installiert.

| Paket | Zweck |
|---|---|
| `docker.io` | Docker |
| `docker-compose-v2` | Docker Compose (funktioniert nur zusammen mit docker.io) |

## Installation

```bash
sudo apt install -y docker.io docker-compose-v2
```

Oder das Skript ausführen:

```bash
bash docker.sh
```

## Testen

Prüfen, ob der Dienst läuft (erwartete Ausgabe: `active`):

```bash
systemctl is-active docker
```

Einen kleinen Test-Container herunterladen und ausführen:

```bash
sudo docker run --rm hello-world
```

Docker lädt dabei das Abbild `hello-world` (wenige Kilobyte) von Docker Hub, startet daraus einen Container und gibt dessen Text aus. Erscheint die Zeile `Hello from Docker!`, funktioniert alles: der Dienst, das Herunterladen aus dem Internet und das Ausführen von Containern. `--rm` löscht den Container nach dem Lauf wieder.

Docker Compose prüfen (gibt die Versionsnummer aus):

```bash
docker compose version
```

Aufräumen: das heruntergeladene Abbild wieder löschen.

```bash
sudo docker rmi hello-world
```

## Hinweise

- Das Skript nimmt den Benutzer nicht in die Gruppe `docker` auf. Deshalb brauchen die `docker`-Befehle `sudo`; ohne `sudo` erscheint die Meldung `permission denied while trying to connect to the docker API`.
