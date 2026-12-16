#!/bin/bash
set -eoux pipefail

# The image is amd64-only: download x86_64 RPMs regardless of the host's architecture.
VECTOR_VERSION="${VECTOR_VERSION:-0.46.1}"
VECTOR_ARCH="${VECTOR_ARCH:-x86_64}"

mkdir -p ./direct_packages
wget --tries=3 -q -O ./direct_packages/vector.rpm \
	"https://yum.vector.dev/stable/vector-0/${VECTOR_ARCH}/vector-${VECTOR_VERSION}-1.${VECTOR_ARCH}.rpm"

# gh release download --repo freelensapp/freelens --pattern "*amd64*rpm*" -D ./direct_packages/
# gh release download --repo Heroic-Games-Launcher/HeroicGamesLauncher --pattern "*rpm*" -D ./direct_packages/
# gh release download --repo kubernetes/minikube --pattern "*latest*x86_64*rpm*" -D ./direct_packages/
# gh release download --repo wagoodman/dive --pattern "*linux*amd64*.rpm" -D ./direct_packages/
