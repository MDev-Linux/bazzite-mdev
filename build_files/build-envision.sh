#!/bin/bash

## Remove Bazzite Version Locks
dnf5 versionlock delete \
    terra-bluez \
    terra-bluez-cups \
    terra-bluez-libs \
    terra-bluez-obexd \
    mesa-dri-drivers \
    mesa-filesystem \
    mesa-libEGL \
    mesa-libGL \
    mesa-libgbm \
    mesa-vulkan-drivers \
    pipewire \
    pipewire-alsa \
    pipewire-gstreamer \
    pipewire-jack-audio-connection-kit \
    pipewire-jack-audio-connection-kit-libs \
    pipewire-libs \
    pipewire-plugin-libcamera \
    pipewire-pulseaudio \
    pipewire-utils

## Bazzite tries to prevent fedora repos from overriding
## terra-mesa repos but unintentionally blocks mesa-libGLU-devel
## dnf5 -y config-manager setopt "*fedora*".exclude="mesa-*
dnf5 install -y \
    --setopt=disable_excludes=fedora \
    mesa-libGLU-devel

## Install Developer Packages
dnf5 install -y \
    libdrm-devel \
    SDL3-devel

## Install Envision WiVRn Dependencies From Fedora Multimedia
dnf5 install -y \
    --enable-repo="fedora-multimedia" \
    ffmpeg-devel \
    x264-devel

## Install Envision Monado Dependencies From Terra Extras
dnf5 install -y \
    --enable-repo="terra-extras" \
    terra-bluez-libs-devel

## Install WMR Dependencies From Terra Mesa
dnf5 install -y \
    --enable-repo="terra-mesa" \
    mesa-libEGL-devel \
    mesa-libgbm-devel \
    mesa-libGL-devel

## Install WMR Dependencies
dnf5 install -y \
    fmt-devel \
    glew-devel \
    gtest-devel \
    jq \
    lz4-devel \
    tbb-devel

## Install Envision Packages
dnf5 install -y \
    envision \
    envision-monado \
    `#envision-wivrn` \
    envision-xrizer \
    monado \
    wivrn \
    xrizer \
    xr-hardware
