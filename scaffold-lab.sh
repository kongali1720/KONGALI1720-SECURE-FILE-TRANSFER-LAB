#!/usr/bin/env bash
set -euo pipefail

ROOT="$HOME/KONGALI1720-SECURE-FILE-TRANSFER-LAB"
cd "$ROOT"

echo "=================================================="
echo " KONGALI1720 SECURE FILE TRANSFER LAB"
echo " STRUCTURE INITIALIZATION"
echo "=================================================="

# Documentation
mkdir -p docs

# FTP Lab
mkdir -p lab/ftp/server
mkdir -p lab/ftp/client
mkdir -p lab/ftp/files

# SFTP Lab
mkdir -p lab/sftp/server
mkdir -p lab/sftp/client
mkdir -p lab/sftp/files

# Exercises
mkdir -p exercises/01-directory-setup
mkdir -p exercises/02-ftp-connection
mkdir -p exercises/03-sftp-connection
mkdir -p exercises/04-upload-download
mkdir -p exercises/05-permission-testing
mkdir -p exercises/06-security-hardening

# Scripts
mkdir -p scripts

# Evidence
mkdir -p evidence/screenshots

# Reports
mkdir -p reports

# Assets
mkdir -p assets

# Create placeholders without overwriting existing files
files=(
  docs/01-INTRODUCTION.md
  docs/02-FTP-FUNDAMENTALS.md
  docs/03-SFTP-FUNDAMENTALS.md
  docs/04-CLIENT-SERVER.md
  docs/05-AUTHENTICATION.md
  docs/06-FILE-PERMISSIONS.md
  docs/07-SECURITY-HARDENING.md
  exercises/01-directory-setup/README.md
  exercises/02-ftp-connection/README.md
  exercises/03-sftp-connection/README.md
  exercises/04-upload-download/README.md
  exercises/05-permission-testing/README.md
  exercises/06-security-hardening/README.md
  reports/report-template.md
  scripts/.gitkeep
  evidence/screenshots/.gitkeep
  assets/.gitkeep
)

for file in "${files[@]}"; do
    if [[ ! -e "$file" ]]; then
        touch "$file"
        echo "[CREATED] $file"
    else
        echo "[EXISTS ] $file - preserved"
    fi
done

echo
echo "=================================================="
echo " STRUCTURE INITIALIZATION COMPLETED"
echo "=================================================="

echo
echo "[INFO] Project directories:"
find . -type d | sort

echo
echo "[INFO] Git status:"
git status --short
