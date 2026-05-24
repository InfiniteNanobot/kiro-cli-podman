# kiro-cli-podman

Kiro CLI をホストに直接インストールせず、Podman コンテナ内で実行するためのセットアップです。

このリポジトリは Ubuntu Jammy ベースのイメージをビルドし、Kiro CLI 2.4.1、AWS CLI v2、GitHub CLI、Rust、jj をインストールします。現在のディレクトリはコンテナ内の `/workspace` にマウントされるため、分離された環境の中からこのリポジトリを操作できます。

## Features

- Isolated environment: Kiro CLI と依存ツールをコンテナ内に閉じ込め、ホスト環境への影響を抑えます。
- Reproducible setup: `Containerfile` と `compose.yaml` から同じイメージを再現できます。
- Workspace mount: このリポジトリをコンテナ内の `/workspace` にマウントします。
- Useful CLI tools included: Kiro CLI、AWS CLI v2、GitHub CLI、Rust、jj を同梱します。

## Requirements

- Linux x86_64
- Podman 4.0 以降
- `podman compose` として使える Podman Compose

## Quick Start

リポジトリをクローンして移動します。

```bash
git clone https://gitlab.com/InfiniteNanobot/kiro-cli-podman.git
cd kiro-cli-podman
```

コンテナをビルドして起動します。

```bash
podman compose up -d
```

インストールされた Kiro CLI のバージョンを確認します。

```bash
podman compose exec kiro-cli kiro-cli --version
```

コンテナ内でシェルを開きます。

```bash
podman compose exec kiro-cli bash
```

## Common Commands

コンテナを起動します。

```bash
podman compose up -d
```

コンテナを停止します。

```bash
podman compose down
```

`Containerfile` や Kiro CLI のバージョンを変更したあと、イメージを再ビルドします。

```bash
podman compose build --no-cache
```

## Version Updates

Kiro CLI のバージョンは `Containerfile` の `KIRO_CLI_VERSION` で定義されています。`compose.yaml` のイメージタグと `Makefile` の `IMAGE_TAG` も同じバージョンに揃えることで、ビルド、起動、クリーンアップの各コマンドが同じイメージを参照します。
