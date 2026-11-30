# 05 - Authentication

## FTP
- Username/password (cleartext by default)
- Anonymous access (insecure, avoid)

## SFTP / SSH
- Password authentication (simple but weaker)
- Public key authentication (recommended)
- Multi-factor (e.g., key + password)

## Key-Based Auth Setup
ssh-keygen -t ed25519 -C "lab@kongali1720"
ssh-copy-id user@host
ssh user@host

## Hardening Tips
- Disable root login
- Disable password auth when keys are used
- Limit users via AllowUsers
