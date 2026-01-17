# kiro-cli-podman

このリポジトリは、Podman コンテナ内で Kiro CLI を安全かつ簡単に実行するためのセットアップを提供します。ホスト環境を汚さず、分離された環境で Kiro CLI の全機能を利用できます。

## Features

    Isolated Environment: コンテナ内に Kiro CLI と依存関係を閉じ込め、ホストシステムへの影響を最小限に抑えて環境をクリーンに保ちます。

    Portability: Podman と公式の Podman Compose があれば、どのマシンでも同じセットアップを簡単に再現できます。

    Simple Setup: Containerfile と compose.yaml を使い、`podman compose up` コマンド一発で環境全体を構築できます。

## Prerequisites

    * Podman（バージョン 4.0 以上を推奨）

## Quick Start

    このリポジトリをクローンしてディレクトリに移動します。
    ```
    git clone https://gitlab.com/InfiniteNanobot/kiro-cli-podman.git
    cd kiro-cli-podman
    ```

    コンテナをバックグラウンドでビルドして起動します。
    ```
    podman compose up -d
    ```
    次のコマンドで Kiro CLI が正しく動作していることを確認します。
    ```
    podman compose exec kiro-cli kiro-cli --version
    # should print: 1.23.0
    ```
    これにより、コンテナ内で Kiro CLI の対話モードが起動します。

## Usage
### Starting and Stopping the Container

    コンテナを起動するには:
    ```
    podman compose up -d
    ```
    コンテナを停止するには:
    ```
    podman compose down
    ```
