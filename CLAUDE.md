# CLAUDE.md

This file provides guidance to Claude Code when working with this repository.

## Project overview

Docker images for [Channels DVR Server](https://getchannels.com/dvr/). The images provide a runtime environment; the Channels DVR binary itself is **not baked in** — it is downloaded at first container startup from `getchannels.com` and stored in the mounted volume.

## Repository structure

| File | Purpose |
|---|---|
| `Dockerfile` | Main image — Alpine, multi-arch (amd64/arm64/arm) |
| `Dockerfile-TVE` | TV Everywhere variant — adds Chromium and Xvfb |
| `Dockerfile-Nvidia` | Nvidia GPU variant — based on Ubuntu + CUDA |
| `run.sh` | Entrypoint script — downloads binary on first run, then starts it |
| `extract-version.sh` | Used in TVE build to pin a Chromium version |
| `Makefile` | Build and push targets |
| `.github/workflows/monthly-rebuild.yml` | Scheduled monthly rebuild via GitHub Actions |

## Build commands

```sh
make docker-upload          # main image (multi-arch)
make docker-upload-tve      # TVE image
make docker-upload-nvidia   # Nvidia image
```

Requires Docker Buildx with multi-platform support (`docker buildx`).

## Images are published to GHCR

```
ghcr.io/schellevis/channels-dvr:latest
ghcr.io/schellevis/channels-dvr:tve
ghcr.io/schellevis/channels-dvr:nvidia
```

Publishing uses the built-in `GITHUB_TOKEN` — no extra secrets needed.

## Key design decisions

- **No binary in image**: Channels DVR is proprietary; the image only contains the Alpine OS + system tools. The binary lives in the Docker volume.
- **`alpine:latest`**: Intentionally unpinned so monthly rebuilds pick up the newest Alpine point release and package security patches.
- **`--no-cache` rebuilds**: The monthly GitHub Actions workflow always builds without cache to ensure fresh base images and packages.
