#!/usr/bin/env bash
set -e
if [[ $# -ne 1 || ! -f "$1" ]]; then echo "Usage: $0 FILE"; exit 1; fi
sha256sum "$1"
