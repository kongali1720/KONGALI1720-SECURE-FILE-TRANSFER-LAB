# Exercise 06 - Security Hardening
Edit /etc/ssh/sshd_config, then:
sudo sshd -t && sudo systemctl restart ssh
sudo ufw allow 22/tcp && sudo ufw enable
