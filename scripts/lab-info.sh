#!/usr/bin/env bash
# Print lab environment summary
set -euo pipefail
echo "== Host =="; uname -a
echo "== Distro =="; cat /etc/os-release | head -n2
echo "== IP =="; hostname -I
echo "== SSH =="; ssh -V 2>&1
echo "== Listening =="; ss -tlnp 2>/dev/null | head -n20
