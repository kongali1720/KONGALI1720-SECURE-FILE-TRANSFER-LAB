#!/usr/bin/env bash
set -euo pipefail
LAB_ROOT="${HOME}/kongali-lab"
mkdir -p "${LAB_ROOT}"/{ftp,sftp}/{server,client,files}
find "${LAB_ROOT}" -maxdepth 3 -print
