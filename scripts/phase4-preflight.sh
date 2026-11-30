#!/usr/bin/env bash
set -u

echo "======================================"
echo " KONGALI1720 SSH/SFTP PREFLIGHT"
echo "======================================"

echo
echo "[1] SSH CLIENT"
command -v ssh && echo "[PASS] SSH client" || echo "[FAIL] SSH client"

echo
echo "[2] SFTP CLIENT"
command -v sftp && echo "[PASS] SFTP client" || echo "[FAIL] SFTP client"

echo
echo "[3] SCP CLIENT"
command -v scp && echo "[PASS] SCP client" || echo "[FAIL] SCP client"

echo
echo "[4] SSH SERVER"
if command -v sshd >/dev/null 2>&1; then
    echo "[FOUND] sshd: $(command -v sshd)"
else
    echo "[NOT INSTALLED] OpenSSH server"
fi

echo
echo "[5] SSH CONFIG"
if [ -f /etc/ssh/sshd_config ]; then
    echo "[FOUND] /etc/ssh/sshd_config"
else
    echo "[NOT FOUND] sshd_config"
fi

echo
echo "[6] SSH SERVICE"
if command -v systemctl >/dev/null 2>&1; then
    systemctl is-active ssh 2>/dev/null || true
elif command -v service >/dev/null 2>&1; then
    service ssh status 2>/dev/null || true
else
    echo "[INFO] Service manager unavailable"
fi

echo
echo "[7] LOCAL SSH PORT"
if command -v ss >/dev/null 2>&1; then
    ss -tln | grep ':22 ' || echo "[INFO] Port 22 not listening"
fi

echo
echo "[8] LAB TEST DIRECTORY"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$ROOT/lab/sftp/client"
mkdir -p "$ROOT/lab/sftp/server"
mkdir -p "$ROOT/lab/ssh/keys"

echo "[PASS] Lab directories ready"

echo
echo "======================================"
echo " PREFLIGHT COMPLETE"
echo "======================================"
echo "No SSH configuration or firewall changes made."
