# 02 - FTP Fundamentals

## What is FTP?
File Transfer Protocol - a standard network protocol used to transfer files
between a client and server on a computer network.

## Architecture
- Control connection - port 21 (commands)
- Data connection - active (port 20) or passive (dynamic)

## Common Commands
USER, PASS, LIST, RETR, STOR, DELE, MKD, RMD, QUIT

## Security Limitations
- Credentials and data sent in cleartext by default
- Use FTPS (FTP over TLS) or SFTP instead when possible

## Lab Notes
Document FTP connection tests in exercises/02-ftp-connection/.
