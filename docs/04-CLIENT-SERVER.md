# 04 - Client-Server Model

## Overview
File transfer involves a server listening for connections and a client
initiating requests.

## FTP
- Server: vsftpd, proftpd
- Client: ftp, FileZilla, lftp

## SFTP
- Server: OpenSSH sshd with SFTP subsystem
- Client: OpenSSH sftp, WinSCP, FileZilla

## Connection Flow (SFTP)
1. TCP handshake to port 22
2. SSH version exchange
3. Key exchange and authentication
4. SFTP subsystem channel opened
5. File operations

## Lab Notes
Diagrams in assets/.
