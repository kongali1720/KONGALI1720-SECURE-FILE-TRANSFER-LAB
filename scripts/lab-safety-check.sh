#!/usr/bin/env bash
# Verify lab is safe to run destructive tests
set -euo pipefail
echo "[*] Checking current directory..."
[ -f README.md ] || { echo "Not in repo root"; exit 1; }
echo "[*] Checking git status..."
git status --short || true
echo "[*] Reminder: only run tests in isolated lab."
