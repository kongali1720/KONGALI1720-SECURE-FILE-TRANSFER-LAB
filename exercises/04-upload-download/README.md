# Exercise 04 - Upload and Download

## Goal
Transfer files in both FTP and SFTP.

## SFTP
sftp labuser@127.0.0.1
put sample.txt
get sample.txt /tmp/sample-copy.txt

## FTP
ftp 127.0.0.1
put sample.txt
get sample.txt /tmp/ftp-copy.txt

## Verify
sha256sum sample.txt /tmp/sample-copy.txt /tmp/ftp-copy.txt

## Evidence
Save checksums and terminal screenshots.
