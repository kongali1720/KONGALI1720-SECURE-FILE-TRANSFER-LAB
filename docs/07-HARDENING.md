# 07 - Hardening
/etc/ssh/sshd_config:
PermitRootLogin no
PasswordAuthentication no
PubkeyAuthentication yes
AllowUsers labuser
MaxAuthTries 3
UFW: ufw allow 22/tcp && ufw enable.
