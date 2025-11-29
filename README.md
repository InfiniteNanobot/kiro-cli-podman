# kiro-cli-podman

This repository provides a setup to run the Kiro CLI safely and easily inside a Podman container. You can use the full functionality of the Kiro CLI in an isolated environment without cluttering your host system.

## Features

    Isolated Environment: Encapsulates the Kiro CLI and its dependencies within a container, minimizing the impact on your host system and keeping it clean.

    Portability: Easily replicate the same setup on any machine with Podman and the official Podman Compose installed.

    Simple Setup: Use a Containerfile and compose.yaml to build the entire environment with just a single podman compose up command.

## Prerequisites

    * Podman (version 4.0 or later is recommended)

## Quick Start

    Clone this repository and navigate to the directory.
    ```
    git clone https://gitlab.com/InfiniteNanobot/kiro-cli-podman.git
    cd kiro-cli-podman
    ```

    Build and start the container in the background.
    ```
    podman compose up -d
    ```
    Verify that the Kiro CLI is working correctly by running the following commands.
    ```
    podman compose exec kiro-cli gemini --version
    # should print: 0.7.0

    podman compose exec kiro-cli gemini chat start
    ```
    This will start the interactive chat mode of the Kiro CLI inside the container.

## Usage
### Starting and Stopping the Container

    To start the container:
    ```
    podman compose up -d
    ```
    To stop the container:
    ```
    podman compose down
    ```
