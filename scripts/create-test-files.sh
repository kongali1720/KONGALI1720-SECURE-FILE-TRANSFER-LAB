#!/usr/bin/env bash
set -e
D="$HOME/KONGALI1720-SECURE-FILE-TRANSFER-LAB/lab/sftp/files"
mkdir -p "$D"
printf 'KONGALI1720 Secure Transfer Lab - synthetic test data\n' > "$D/sample.txt"
printf 'No real credentials or sensitive information.\n' > "$D/test-notice.txt"
sha256sum "$D"/*.txt
