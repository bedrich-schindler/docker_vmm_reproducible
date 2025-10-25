FROM        ubuntu:24.04
RUN apt-get update \
  && apt-get install -y \
    build-essential \
    bsdmainutils \
    cmake \
    pkg-config \
    git \
    python3 \
    unzip \
    wget
WORKDIR     /workspace
