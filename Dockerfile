FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=UTC

# Install AOSP & Kernel build dependencies
RUN apt-get update && apt-get install -y \
    software-properties-common \
    apt-transport-https \
    ca-certificates \
    gnupg \
    curl \
    wget \
    git \
    git-lfs \
    unzip \
    zip \
    rsync \
    bc \
    bison \
    flex \
    gperf \
    build-essential \
    clang \
    lld \
    llvm \
    gcc \
    g++ \
    make \
    cmake \
    ninja-build \
    ccache \
    python3 \
    python3-pip \
    python3-venv \
    python-is-python3 \
    openjdk-17-jdk \
    libc6-dev \
    libssl-dev \
    libelf-dev \
    libncurses-dev \
    liblz4-tool \
    lz4 \
    zlib1g-dev \
    libxml2-utils \
    xsltproc \
    pkg-config \
    device-tree-compiler \
    imagemagick \
    file \
    jq \
    htop \
    tree \
    vim \
    nano \
    openssh-server \
    sudo \
    locales \
    && rm -rf /var/lib/apt/lists/*

# Locale
RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

# Install Google's repo tool
RUN curl https://storage.googleapis.com/git-repo-downloads/repo \
    -o /usr/local/bin/repo && \
    chmod +x /usr/local/bin/repo

# Create a normal user
RUN useradd -ms /bin/bash builder && \
    usermod -aG sudo builder && \
    echo "builder ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

USER builder
WORKDIR /home/builder

# Configure Git LFS
RUN git lfs install

# Configure ccache
ENV USE_CCACHE=1
ENV CCACHE_DIR=/home/builder/.ccache
ENV CCACHE_MAXSIZE=100G

# Default shell
CMD ["/bin/bash"]
