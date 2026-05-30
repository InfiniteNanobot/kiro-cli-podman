FROM ubuntu:jammy

ARG KIRO_CLI_VERSION=2.4.1
ENV KIRO_CLI_VERSION=${KIRO_CLI_VERSION}

RUN apt-get update && apt-get install -y \
    curl \
    unzip \
    git \
    && rm -rf /var/lib/apt/lists/*

# Install Deno
RUN curl --proto '=https' --tlsv1.2 -sSf https://deno.land/install.sh | sh
ENV PATH="/root/.deno/bin:${PATH}"

# Install Kiro CLI
RUN curl --proto "=https" --tlsv1.2 -sSf "https://desktop-release.q.us-east-1.amazonaws.com/${KIRO_CLI_VERSION}/kirocli-x86_64-linux.zip" -o "kirocli.zip" \
    && unzip kirocli.zip \
    && ./kirocli/install.sh --force --no-confirm \
    && rm -rf kirocli.zip kirocli

CMD ["bash"]
