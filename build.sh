#!/usr/bin/env bash
# Build script for Sonic the Hedgehog 3 (Dec 22, 1993 Demo) Disassembly
# Auto-detects macOS / Linux / FreeBSD architecture and verifies SHA-256 bit-perfection.
set -euo pipefail
cd "$(dirname "$0")"

EXPECTED_SHA256="5dec3b623ce0171f802c93e5452d237f38aee6f210ae8ac676ece4542a21d731"

OS="$(uname -s)"
ARCH="$(uname -m)"
case "$OS:$ARCH" in
    Darwin:arm64|Darwin:aarch64)  TOOL_DIR="build_tools/Mac-arm" ;;
    Darwin:x86_64)                TOOL_DIR="build_tools/Mac-x86_64" ;;
    Linux:x86_64)                 TOOL_DIR="build_tools/Linux-x86_64" ;;
    Linux:aarch64|Linux:arm64)    TOOL_DIR="build_tools/Linux-aarch64" ;;
    Linux:i386|Linux:i686)        TOOL_DIR="build_tools/Linux-x86" ;;
    FreeBSD:amd64|FreeBSD:x86_64) TOOL_DIR="build_tools/BSD-x86_64" ;;
    *)
        echo "Unsupported platform: $OS/$ARCH (install Macro Assembler AS 'asl' and 'p2bin' on PATH)" >&2
        exit 1
        ;;
esac

ASL="./$TOOL_DIR/asl"
P2BIN="./$TOOL_DIR/p2bin"

rm -f s3demo.p s3demo.bin s3demo.log s3demo.lst

echo "Assembling s3demo.asm using $ASL..."
"$ASL" -xx -n -q -A -L -U -E -i . s3demo.asm
if [ ! -f s3demo.p ]; then
    echo "Assembly failed! See s3demo.log:" >&2
    cat s3demo.log >&2 || true
    exit 1
fi

"$P2BIN" -p=FF s3demo.p s3demo.bin
rm -f s3demo.p

if command -v shasum >/dev/null 2>&1; then
    BUILT_SHA256="$(shasum -a 256 s3demo.bin | awk '{print $1}')"
elif command -v sha256sum >/dev/null 2>&1; then
    BUILT_SHA256="$(sha256sum s3demo.bin | awk '{print $1}')"
else
    echo "Built s3demo.bin (no shasum/sha256sum found to verify hash)."
    exit 0
fi

echo "Built SHA-256:    $BUILT_SHA256"
echo "Expected SHA-256: $EXPECTED_SHA256"

if [ "$BUILT_SHA256" = "$EXPECTED_SHA256" ]; then
    echo "SUCCESS: s3demo.bin is BIT-PERFECT (1,048,576 bytes identical to original Dec 22, 1993 demo ROM)!"
else
    echo "WARNING: Built ROM hash differs from original Dec 22, 1993 demo ROM." >&2
    exit 1
fi
