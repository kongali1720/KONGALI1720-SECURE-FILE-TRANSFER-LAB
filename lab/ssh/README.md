# SSH Lab

## Purpose
Practice SSH key management, config, and hardening.

## Layout
- config/  - sample sshd_config and client config
- keys/    - placeholder for key files (never commit private keys)
- files/   - test files for scp/sftp

## Quick Start
ssh-keygen -t ed25519 -f lab/ssh/keys/lab_ed25519 -C "lab@kongali1720"
