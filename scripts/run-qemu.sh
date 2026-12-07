#!/usr/bin/env bash

set -Eeuo pipefail

cd "$(dirname "$0")/.."

ISO_PATH="${ISO_PATH:-kapil-linux-amd64.hybrid.iso}"
MEMORY_MB="${MEMORY_MB:-4096}"
CPUS="${CPUS:-4}"
QEMU_BIN="${QEMU_BIN:-qemu-system-x86_64}"

if [[ ! -s "$ISO_PATH" ]]; then
    echo "ERROR: ISO not found or empty:"
    echo "  $ISO_PATH"
    echo
    echo "Build the OS first with:"
    echo "  ./scripts/build.sh"
    echo
    echo "You can select another image with ISO_PATH=/path/to/image.iso."
    exit 1
fi

if ! command -v "$QEMU_BIN" >/dev/null 2>&1; then
    echo "ERROR: QEMU executable '$QEMU_BIN' was not found."
    echo "Install qemu-system-x86, then run this script again."
    exit 1
fi

if [[ ! "$MEMORY_MB" =~ ^[1-9][0-9]*$ ]]; then
    echo "ERROR: MEMORY_MB must be a positive integer (in MiB)."
    exit 1
fi

if [[ ! "$CPUS" =~ ^[1-9][0-9]*$ ]]; then
    echo "ERROR: CPUS must be a positive integer."
    exit 1
fi

QEMU_ARGS=(
    -m "$MEMORY_MB"
    -smp "$CPUS"
    -cdrom "$ISO_PATH"
    -boot order=d
)

# Use KVM when available; otherwise QEMU transparently falls back to TCG.
if [[ -e /dev/kvm && -r /dev/kvm && -w /dev/kvm ]]; then
    QEMU_ARGS+=(-enable-kvm -cpu host)
    echo "Using KVM acceleration."
else
    echo "KVM is unavailable; QEMU will use software emulation."
fi

echo "Starting Kapil Linux in QEMU..."
echo "ISO:    $ISO_PATH"
echo "Memory: $MEMORY_MB MiB"
echo "CPUs:   $CPUS"
echo

exec "$QEMU_BIN" "${QEMU_ARGS[@]}"
