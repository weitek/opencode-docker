# Base image
FROM ubuntu:22.04

# Avoid prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Install dependencies for Homebrew and ttyd
RUN apt-get update && apt-get install -y \
    curl \
    git \
    wget \
    mc \
    build-essential \
    procps \
    sudo \
    && rm -rf /var/lib/apt/lists/*

# Install ttyd separately as it might not be in the base ubuntu 22.04 repo in some environments, 
# or we need to ensure it's installed.
RUN apt-get update && apt-get install -y ttyd || (echo "ttyd not found in apt, installing via other method" && \
    curl -L https://github.com/tsl0922/ttyd/releases/latest/download/ttyd.x86_64-linux -o /usr/local/bin/ttyd && \
    chmod +x /usr/local/bin/ttyd) && rm -rf /var/lib/apt/lists/*

# Create a user for Homebrew (brew doesn't like root)
RUN useradd -m -s /bin/bash opencodeuser && \
    echo "opencodeuser ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

USER opencodeuser
WORKDIR /home/opencodeuser

# Install Homebrew
RUN /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Add Homebrew to PATH
ENV PATH="/home/linuxbrew/.linuxbrew/bin:/home/linuxbrew/.linuxbrew/sbin:${PATH}"

# Install opencode
RUN brew install anomalyco/tap/opencode

# Install ollama
RUN brew install ollama

# Set working directory for the opencode tool
WORKDIR /work
