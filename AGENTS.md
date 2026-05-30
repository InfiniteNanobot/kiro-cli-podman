# Agent Context for Repository Maintenance

This document provides context information for AI agents assisting with the maintenance and operation of the kiro-cli-podman repository.

## Repository Purpose

Provide a safe and easy setup to run Kiro CLI inside a Podman container. Minimize impact on the host system while enabling full Kiro CLI functionality in an isolated environment.

## Key Files

- `Containerfile`: Container image definition based on Ubuntu Jammy. Installs AWS CLI v2, Deno, and Kiro CLI v2.4.1
- `compose.yaml`: Podman Compose configuration. Includes workspace mount and timezone settings (Asia/Tokyo)
- `README.md`: English documentation
- `README_ja.md`: Japanese documentation (simplified version)

## Maintenance Guidelines

1. **Version Management**: Update `KIRO_CLI_VERSION` when new Kiro CLI releases are available
2. **Minimal Configuration**: Install only essential dependencies
3. **Security**: Install packages only from official sources (HTTPS, TLS 1.2+)
4. **Documentation Sync**: Keep README.md and README_ja.md content consistent

## Important Notes for Changes

- When modifying Containerfile, rebuild image with `podman compose build --no-cache`
- Synchronize README updates when changing versions
- Keep compose.yaml image tag aligned with Kiro CLI version

## Supported Environment

- Podman 4.0 or later
- Linux (x86_64)
