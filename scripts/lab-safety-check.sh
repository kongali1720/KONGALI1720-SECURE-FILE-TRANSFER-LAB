#!/usr/bin/env bash
echo '=== Git Root ==='; git rev-parse --show-toplevel
echo '=== Branch ==='; git branch --show-current
echo '=== Status ==='; git status --short
echo '=== Key-file names to review (not contents) ==='; find . -type f \( -name '*.pem' -o -name '*.key' -o -name '*.p12' -o -name '*.pfx' \) -print
