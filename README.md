# kiro-cli-podman

Run Kiro CLI in a Podman container without installing the CLI and its toolchain directly on your host.

This repository builds an Ubuntu Jammy based image that includes Kiro CLI 2.4.1, AWS CLI v2, GitHub CLI, Rust, and jj. The current directory is mounted into the container as `/workspace`, so you can work on the repository from inside the isolated environment.

## Features

- Isolated environment: keeps Kiro CLI and its dependencies inside the container.
- Reproducible setup: builds the same image from `Containerfile` and `compose.yaml` on any supported machine.
- Workspace mount: mounts this repository at `/workspace` in the container.
- Useful CLI tools included: Kiro CLI, AWS CLI v2, GitHub CLI, Rust, and jj.

## Requirements

- Linux x86_64
- Podman 4.0 or later
- Podman Compose compatible with `podman compose`

## Quick Start

Clone the repository and move into it.

```bash
git clone https://gitlab.com/InfiniteNanobot/kiro-cli-podman.git
cd kiro-cli-podman
```

Build and start the container.

```bash
podman compose up -d
```

Check the installed Kiro CLI version.

```bash
podman compose exec kiro-cli kiro-cli --version
```

Open a shell inside the container.

```bash
podman compose exec kiro-cli bash
```

## Common Commands

Start the container:

```bash
podman compose up -d
```

Stop the container:

```bash
podman compose down
```

Rebuild the image after changing `Containerfile` or the Kiro CLI version:

```bash
podman compose build --no-cache
```

## Version Updates

The Kiro CLI version is defined in `Containerfile` as `KIRO_CLI_VERSION`. Keep the image tag in `compose.yaml` and `IMAGE_TAG` in `Makefile` aligned with the same version so build, run, and cleanup commands all refer to the same image.
