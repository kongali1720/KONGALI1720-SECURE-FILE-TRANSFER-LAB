# Network Architecture

## Topology
Windows Host
  |
  v
WSL2 Ubuntu
  |- sshd (22)
  |- vsftpd (21, 40000-40100)

## Isolation
- Lab network isolated from production
- Firewall restricts inbound to 22 (and 21 if needed)

## Diagram Placeholder
Replace with real PNG in assets/ when available.
