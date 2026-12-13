ARG IMAGE=ubuntu:20.04
ARG PREFIX=/usr/local

FROM ${IMAGE} AS builder

ARG DEBIAN_FRONTEND=noninteractive

ARG CC=gcc-10

RUN apt-get update \
  && apt-get -y install --no-install-recommends \
    build-essential \
    ca-certificates \
    curl \
    $CC \
    gettext \
    git \
    ninja-build \
    python3-pip \
    unzip \
  && export PIP_BREAK_SYSTEM_PACKAGES=1 \
  && pip install cmake

COPY scripts/*.sh /usr/bin/

ARG TAG=nightly
ARG NEOVIM_VERSION

ARG PREFIX
ARG BUILD_TYPE=RelWithDebInfo
ARG MODE=install

CMD ["start.sh"]
