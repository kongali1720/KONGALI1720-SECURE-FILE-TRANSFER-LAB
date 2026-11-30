# 04 - Client-Server Model
Server: vsftpd/proftpd/sshd. Client: ftp/lftp/sftp/FileZilla/WinSCP.
SFTP flow: TCP 22 -> SSH handshake -> auth -> subsystem -> file ops.
