### channels-dvr-docker

Docker images voor [Channels DVR Server](https://getchannels.com/dvr/). De images zijn beschikbaar via GitHub Container Registry (GHCR).

## Beschikbare images

| Image | Platformen | Omschrijving |
|---|---|---|
| `ghcr.io/schellevis/channels-dvr:latest` | amd64, arm64, arm/v7, arm | Standaard image (Alpine) |
| `ghcr.io/schellevis/channels-dvr:tve` | amd64, arm64 | Met Chromium voor TV Everywhere |
| `ghcr.io/schellevis/channels-dvr:nvidia` | amd64 | Met Nvidia CUDA voor GPU transcoding |

## Gebruik

```yaml
services:
  channels-dvr:
    image: ghcr.io/schellevis/channels-dvr:latest
    restart: unless-stopped
    network_mode: host
    volumes:
      - /path/to/data:/channels-dvr
```

### Omgevingsvariabelen

| Variabele | Omschrijving |
|---|---|
| `CHANNELS_HOST` | Bind aan een specifiek IP-adres |
| `CHANNELS_PORT` | Poort (standaard: 8089) |

## Hoe het werkt

De Docker image bevat alleen Alpine Linux met `curl`, `tzdata` en `tini`. De Channels DVR binary zelf wordt **niet** meegeleverd in de image — bij de eerste opstart downloadt de container automatisch de nieuwste binary van `getchannels.com`. De binary wordt opgeslagen in het gemounte volume, zodat hij bij een herstart niet opnieuw gedownload hoeft te worden.

Om Channels DVR bij te werken: verwijder `/channels-dvr/latest/` uit het volume en herstart de container.

## Zelf bouwen

```sh
# Standaard image
make docker-upload

# TVE image
make docker-upload-tve

# Nvidia image
make docker-upload-nvidia
```

## Automatische rebuilds

De images worden automatisch maandelijks opnieuw gebouwd (zonder cache) via GitHub Actions. Hierdoor worden Alpine base image updates en security patches voor systeempakketten automatisch meegenomen.
