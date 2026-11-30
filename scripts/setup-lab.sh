#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

echo "=== KONGALI1720 SECURE FILE TRANSFER LAB SETUP ==="
echo "Repository: $ROOT"
echo

if command -v apt-get >/dev/null 2>&1; then
    echo "Detected Debian/Ubuntu/WSL."
    echo "Install required tools manually if missing:"
    echo "  sudo apt update"
    echo "  sudo apt install -y openssh-client openssh-server git python3"
else
    echo "Package manager not detected. Use your OS package manager."
fi

echo
echo "Checking tools..."
bash scripts/check-tools.sh

echo
echo "Creating lab sample files..."
bash scripts/create-test-files.sh

echo
echo "Setup completed. No services were started automatically."
