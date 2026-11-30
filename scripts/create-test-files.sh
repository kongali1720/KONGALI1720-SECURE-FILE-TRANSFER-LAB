#!/usr/bin/env bash
set -euo pipefail
OUT_DIR="${1:-./lab/sftp/files}"
mkdir -p "${OUT_DIR}"
echo "KONGALI1720 Secure File Transfer Lab - sample." > "${OUT_DIR}/sample.txt"
dd if=/dev/urandom of="${OUT_DIR}/random.bin" bs=1M count=1 status=none
sha256sum "${OUT_DIR}/sample.txt" "${OUT_DIR}/random.bin"
