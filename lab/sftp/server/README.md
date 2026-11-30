# SFTP Server Lab
sudo apt install -y openssh-server
sudo systemctl enable --now ssh
sudo adduser labuser
sudo mkdir -p /home/labuser/sftp/files
sudo chown labuser:labuser /home/labuser/sftp/files
