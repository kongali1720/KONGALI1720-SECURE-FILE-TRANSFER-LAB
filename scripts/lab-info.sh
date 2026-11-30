#!/usr/bin/env bash
echo '=== HOST ==='; hostname
echo '=== KERNEL ==='; uname -a
echo '=== IP ==='; ip -brief addr
echo '=== ROUTES ==='; ip route
echo '=== LISTENING ==='; ss -tuln
