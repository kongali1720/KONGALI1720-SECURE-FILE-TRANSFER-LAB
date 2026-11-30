# Continuous Integration Validation

This repository uses GitHub Actions to perform basic automated checks.

## Validation Scope

- Shell syntax validation for scripts.
- Required repository structure verification.
- Required project files verification.

## Workflow

The workflow runs on pushes to the main branch, feature branches,
pull requests, and manual dispatch.

## Security Scope

This workflow performs static validation only. It does not connect to
external FTP/SFTP servers or perform unauthorized network testing.
