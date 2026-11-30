#!/usr/bin/env bash
# Verify required tools are installed
set -uo pipefail

check() {
  if command -v "$1" >/dev/null 2>&1; then
    echo "[OK]  $1 -> $(command -v "$1")"
  else
    echo "[MISSING] $1"
  fi
}

echo "== Required tools =="
check ssh
check sftp
check sshd
check ftp
check lftp
check ufw
check sha256sum

echo
echo "== Versions =="
ssh -V 2>&1 || true
sftp -h 2>&1 | head -n1 || true
