#!/usr/bin/env bash

set -Eeuo pipefail

cd "$(dirname "$0")/.."

ISO_FILE="kapil-linux-amd64.hybrid.iso"
MIN_FREE_KB=$((20 * 1024 * 1024))

echo "======================================"
echo "       Build-LFS / Kapil Linux"
echo "======================================"
echo

for tool in lb df awk tee sha256sum; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        echo "ERROR: Required command '$tool' was not found."
        echo "Install Debian live-build and the standard build utilities first."
        exit 1
    fi
done

SUDO=()
if (( EUID != 0 )); then
    if ! command -v sudo >/dev/null 2>&1; then
        echo "ERROR: sudo is required to run the live-build build stage."
        exit 1
    fi

    echo "Checking sudo access..."
    sudo -v
    SUDO=(sudo)
fi

AVAILABLE_KB="$(df -Pk . | awk 'NR == 2 { print $4 }')"
if [[ "$AVAILABLE_KB" =~ ^[0-9]+$ ]]; then
    echo "Available disk space: $((AVAILABLE_KB / 1024 / 1024)) GiB"
    if (( AVAILABLE_KB < MIN_FREE_KB )); then
        echo "WARNING: Less than 20 GiB is free. The build may run out of disk space."
    fi
fi

echo
echo "Configuring live-build..."
./auto/config

echo
echo "Starting the ISO build. Full output is saved to build.log."
if "${SUDO[@]}" lb build 2>&1 | tee build.log; then
    :
else
    status=$?
    echo
    echo "ERROR: live-build failed (exit status $status)."
    echo "Review build.log for the first package or configuration error."
    exit "$status"
fi

if [[ ! -s "$ISO_FILE" ]]; then
    echo "ERROR: Build finished without producing the expected ISO:"
    echo "  $ISO_FILE"
    echo "Check the live-build output and image-name configuration."
    exit 1
fi

echo
echo "======================================"
echo "         BUILD FINISHED"
echo "======================================"
ls -lh "$ISO_FILE"
sha256sum "$ISO_FILE"
