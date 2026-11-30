#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE="$ROOT/lab/sftp/files"
TMP="$(mktemp -d)"

trap 'rm -rf "$TMP"' EXIT

echo "======================================"
echo " KONGALI1720 FILE INTEGRITY TEST LAB"
echo "======================================"

PASS=0
FAIL=0

for FILE in "$SOURCE"/*.txt; do
    [ -f "$FILE" ] || continue

    NAME="$(basename "$FILE")"
    COPY="$TMP/$NAME"

    echo
    echo "[TEST] $NAME"

    ORIGINAL_HASH="$(sha256sum "$FILE" | awk '{print $1}')"

    cp "$FILE" "$COPY"

    COPY_HASH="$(sha256sum "$COPY" | awk '{print $1}')"

    if [[ "$ORIGINAL_HASH" == "$COPY_HASH" ]]; then
        echo "[PASS] Copy integrity verified"
        echo "[SHA256] $ORIGINAL_HASH"
        PASS=$((PASS + 1))
    else
        echo "[FAIL] Hash mismatch"
        FAIL=$((FAIL + 1))
    fi

    # Controlled tampering simulation on temporary copy only
    printf 'TAMPER_TEST\n' >> "$COPY"

    TAMPER_HASH="$(sha256sum "$COPY" | awk '{print $1}')"

    if [[ "$ORIGINAL_HASH" != "$TAMPER_HASH" ]]; then
        echo "[PASS] Tampering detected"
        PASS=$((PASS + 1))
    else
        echo "[FAIL] Tampering not detected"
        FAIL=$((FAIL + 1))
    fi
done

echo
echo "======================================"
echo " RESULTS"
echo "======================================"
echo "Passed : $PASS"
echo "Failed : $FAIL"

if [[ "$FAIL" -eq 0 ]]; then
    echo "[SUCCESS] INTEGRITY LAB PASSED"
else
    echo "[WARNING] CHECK FAILED"
    exit 1
fi
