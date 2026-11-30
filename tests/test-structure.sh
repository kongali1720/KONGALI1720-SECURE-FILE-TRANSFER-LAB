#!/usr/bin/env bash
set -e
fail=0
for d in docs lab/ftp/server lab/ftp/client lab/sftp/server lab/sftp/client \
         exercises scripts evidence/screenshots reports wiki-ready; do
  [ -d "$d" ] || { echo "MISSING: $d"; fail=1; }
done
for f in README.md LICENSE SECURITY.md .gitignore docs/01-INTRODUCTION.md \
         scripts/check-tools.sh reports/report-template.md; do
  [ -s "$f" ] || { echo "EMPTY/MISSING: $f"; fail=1; }
done
[ $fail -eq 0 ] && echo "Structure OK" || exit 1
