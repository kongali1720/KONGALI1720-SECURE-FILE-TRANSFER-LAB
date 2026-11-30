# SSH Fundamentals

## What is SSH?
Secure Shell - encrypted remote login and command execution (port 22).

## Key Concepts
- Host keys identify server
- User keys authenticate client
- Known_hosts prevents MITM
- authorized_keys grants access

## Common Commands
ssh user@host
ssh-keygen -t ed25519
ssh-copy-id user@host
scp file user@host:/path
