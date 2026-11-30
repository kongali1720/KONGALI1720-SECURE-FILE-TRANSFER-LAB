# SFTP Server Lab

## Install (Ubuntu/WSL)
sudo apt update
sudo apt install -y openssh-server
sudo systemctl enable --now ssh

## Enable SFTP Subsystem
Ensure /etc/ssh/sshd_config contains:
Subsystem sftp /usr/lib/openssh/sftp-server

## Create Lab User
sudo adduser labuser
sudo mkdir -p /home/labuser/sftp/files
sudo chown labuser:labuser /home/labuser/sftp/files

## Validate
sudo sshd -t
sudo systemctl restart ssh
