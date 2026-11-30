# 07 - Security Hardening

## Purpose
Deep-dive hardening beyond basic SSH config: OS, service, and network layers.

## Checklist
- Disable unused services
- Remove default accounts
- Enforce strong password policy
- Enable audit logging (auditd)
- Restrict SSH to key-only auth
- Apply principle of least privilege
- Keep packages patched (unattended-upgrades)
- Enable host firewall (UFW/nftables)

## Verification
sshd -T | grep -Ei 'permitrootlogin|passwordauthentication'
sudo ufw status verbose
sudo systemctl status auditd

## Evidence
Save command output under evidence/logs/.
