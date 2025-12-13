FROM ubuntu:jammy

ARG KIRO_CLI_VERSION=1.21.0
ENV KIRO_CLI_VERSION=${KIRO_CLI_VERSION}

RUN apt-get update && apt-get install -y \
    curl \
    unzip \
    && rm -rf /var/lib/apt/lists/*

RUN curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip" \
    && unzip awscliv2.zip \
    && ./aws/install \
    && rm -rf awscliv2.zip aws

WORKDIR /workspace

CMD ["bash"]
