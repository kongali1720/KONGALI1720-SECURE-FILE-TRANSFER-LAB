# FTP Server Lab

## Install (Ubuntu/WSL)
sudo apt update
sudo apt install -y vsftpd
sudo systemctl enable --now vsftpd

## Minimal Config (/etc/vsftpd.conf)
anonymous_enable=NO
local_enable=YES
write_enable=YES
chroot_local_user=YES
allow_writeable_chroot=YES
pasv_enable=YES
pasv_min_port=40000
pasv_max_port=40100

## Notes
- FTP is not encrypted - lab use only.
- Document configs in exercises/02-ftp-connection/.
