#!/usr/bin/env bash
# Create sample files for transfer tests
set -euo pipefail

OUT_DIR="${1:-./lab/sftp/files}"
mkdir -p "${OUT_DIR}"

cat > "${OUT_DIR}/sample.txt" << 'INNER'
KONGALI1720 Secure File Transfer Lab - sample file.
INNER

dd if=/dev/urandom of="${OUT_DIR}/random.bin" bs=1M count=1 status=none
sha256sum "${OUT_DIR}/sample.txt" "${OUT_DIR}/random.bin"
echo "[*] Files created in ${OUT_DIR}"
