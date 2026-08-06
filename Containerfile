FROM almalinux:10.2

ARG KIRO_CLI_VERSION=2.16.0
ENV KIRO_CLI_VERSION=${KIRO_CLI_VERSION}

RUN dnf install -y 'dnf-command(config-manager)' \
  && dnf config-manager --set-enabled crb \
  && dnf config-manager --add-repo https://cli.github.com/packages/rpm/gh-cli.repo \
  && dnf groupinstall -y "Development Tools" \
  && dnf install -y git poppler-utils gh tar gzip unzip \
    openssl-devel readline-devel zlib-devel libyaml-devel libffi-devel \
    gdbm-devel ncurses-devel \
  && dnf clean all

# Install AWS CLI v2
RUN curl --proto '=https' --tlsv1.2 -sSf "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip" \
    && unzip awscliv2.zip \
    && ./aws/install \
    && rm -rf awscliv2.zip aws

# Install Kiro CLI
RUN curl --proto "=https" --tlsv1.2 -sSf "https://desktop-release.q.us-east-1.amazonaws.com/${KIRO_CLI_VERSION}/kirocli-x86_64-linux.zip" -o "kirocli.zip" \
    && unzip kirocli.zip \
    && ./kirocli/install.sh --force --no-confirm \
    && rm -rf kirocli.zip kirocli

CMD ["bash"]
