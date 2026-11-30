#!/usr/bin/env bash
set -uo pipefail
check() { command -v "$1" >/dev/null 2>&1 && echo "[OK]  $1" || echo "[MISSING] $1"; }
for t in ssh sftp sshd ftp lftp ufw sha256sum; do check "$t"; done
ssh -V 2>&1 || true
