### channels-dvr-docker

Docker images for [Channels DVR Server](https://getchannels.com/dvr/). Images are published to GitHub Container Registry (GHCR).

## Available images

| Image | Platforms | Description |
|---|---|---|
| `ghcr.io/schellevis/channels-dvr:latest` | amd64, arm64, arm/v7, arm | Standard image (Alpine) |
| `ghcr.io/schellevis/channels-dvr:tve` | amd64, arm64 | With Chromium for TV Everywhere |
| `ghcr.io/schellevis/channels-dvr:nvidia` | amd64 | With Nvidia CUDA for GPU transcoding |

## Usage

```yaml
services:
  channels-dvr:
    image: ghcr.io/schellevis/channels-dvr:latest
    restart: unless-stopped
    network_mode: host
    volumes:
      - /path/to/data:/channels-dvr
```

### Environment variables

| Variable | Description |
|---|---|
| `CHANNELS_HOST` | Bind to a specific IP address |
| `CHANNELS_PORT` | Port (default: 8089) |

## How it works

The Docker image contains only Alpine Linux with `curl`, `tzdata` and `tini`. The Channels DVR binary itself is **not included** in the image — on first startup the container automatically downloads the latest binary from `getchannels.com`. The binary is stored in the mounted volume so it does not need to be re-downloaded on subsequent restarts.

To update Channels DVR: remove `/channels-dvr/latest/` from the volume and restart the container.

## Building locally

```sh
# Standard image
make docker-upload

# TVE image
make docker-upload-tve

# Nvidia image
make docker-upload-nvidia
```

## Automatic rebuilds

Images are automatically rebuilt monthly (no cache) via GitHub Actions. This ensures Alpine base image updates and security patches for system packages are picked up. A smoke test verifies the Channels DVR binary can be downloaded successfully before publishing.
