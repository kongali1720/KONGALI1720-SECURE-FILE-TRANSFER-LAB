# 03 - SFTP Fundamentals

## What is SFTP?
SSH File Transfer Protocol - a secure file transfer protocol that runs over
an SSH connection (default port 22).

## Advantages
- Encrypted in transit
- Uses existing SSH authentication (keys/passwords)
- Supports rich file operations (rename, chmod, resume)

## Basic Usage
sftp username@host
sftp> pwd
sftp> ls
sftp> put file.txt
sftp> get file.txt
sftp> exit

## Lab Notes
Record SFTP sessions in exercises/03-sftp-connection/.
