# Troubleshooting

## SSH Connection Refused
- Check service: systemctl status ssh
- Check port: ss -tlnp | grep :22
- Check firewall: ufw status

## Permission Denied
- Verify key perms: chmod 600 ~/.ssh/id_ed25519
- Check authorized_keys content
- Review auth.log

## SFTP Fails After Login
- Verify Subsystem sftp line in sshd_config
- Restart ssh: sudo systemctl restart ssh

## FTP Passive Mode Fails
- Open pasv_min_port/pasv_max_port in firewall
