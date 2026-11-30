#!/usr/bin/env bash
for t in git ssh sftp scp curl wget sha256sum ss ip python3; do
  if command -v "$t" >/dev/null 2>&1; then echo "[FOUND] $t: $(command -v "$t")"; else echo "[MISSING] $t"; fi
done
