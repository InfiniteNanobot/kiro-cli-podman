FROM ubuntu:jammy

ARG KIRO_CLI_VERSION=1.26.2
ENV KIRO_CLI_VERSION=${KIRO_CLI_VERSION}

RUN apt-get update && apt-get install -y \
    curl \
    unzip \
    git \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

RUN curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip" \
    && unzip awscliv2.zip \
    && ./aws/install \
    && rm -rf awscliv2.zip aws

# Install Kiro CLI using correct official command.
RUN curl --proto "=https" --tlsv1.2 -sSf "https://desktop-release.q.us-east-1.amazonaws.com/${KIRO_CLI_VERSION}/kirocli-x86_64-linux.zip" -o "kirocli.zip" \
    && unzip kirocli.zip \
    && ./kirocli/install.sh --force --no-confirm \
    && rm -rf kirocli.zip kirocli

RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
ENV PATH="/root/.cargo/bin:${PATH}"
RUN cargo install --locked --bin jj jj-cli

WORKDIR /workspace

CMD ["bash"]
