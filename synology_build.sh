#!/bin/bash

export ALL_PROXY=http://192.168.31.131:7890

# curl -fSL "https://github.com/docker/buildx/releases/download/v0.30.1/buildx-v0.30.1.linux-${ARCH}"   -o ~/.docker/cli-plugins/docker-buildx
# chmod +x ~/.docker/cli-plugins/docker-buildx
# docker buildx version

docker build --build-arg ALL_PROXY=$ALL_PROXY -t ghcr.io/engigu/baihu:base-local -f docker/Dockerfile.base .
DOCKER_BUILDKIT=1 docker build --build-arg ALL_PROXY=$ALL_PROXY --build-arg BASE_TAG=base-local -t baihu:local -f docker/Dockerfile .
