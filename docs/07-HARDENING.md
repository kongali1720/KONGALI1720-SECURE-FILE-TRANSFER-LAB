# 07 - Hardening

## SSH Server (/etc/ssh/sshd_config)
PermitRootLogin no
PasswordAuthentication no
PubkeyAuthentication yes
AllowUsers labuser
MaxAuthTries 3
ClientAliveInterval 300

## Firewall (UFW)
sudo ufw allow 22/tcp
sudo ufw enable
sudo ufw status verbose

## FTP Hardening
- Prefer SFTP
- If FTP required, use FTPS and restrict source IPs
- Disable anonymous login
- Chroot users to their home

## Verification
- sshd -t to validate config
- Review logs: /var/log/auth.log
- Port scan locally: ss -tlnp
