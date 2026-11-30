#!/usr/bin/env bash
# Setup lab directories and test files
set -euo pipefail

LAB_ROOT="${HOME}/kongali-lab"
echo "[*] Creating ${LAB_ROOT}"
mkdir -p "${LAB_ROOT}"/{ftp,sftp}/{server,client,files}
echo "[*] Done. Tree:"
find "${LAB_ROOT}" -maxdepth 3 -print
