# Exercise 06 - Security Hardening

## Goal
Apply and verify SSH hardening.

## Steps
1. Edit /etc/ssh/sshd_config:
   PermitRootLogin no
   PasswordAuthentication no
   PubkeyAuthentication yes
   MaxAuthTries 3
2. Validate:
   sudo sshd -t
   sudo systemctl restart ssh
3. Test password login fails, key-based login succeeds.
4. Enable UFW:
   sudo ufw allow 22/tcp
   sudo ufw enable

## Evidence
Save sshd -T, UFW status, and login test transcripts.
