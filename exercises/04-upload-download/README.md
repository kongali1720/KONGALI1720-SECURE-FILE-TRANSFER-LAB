# Exercise 04 - Upload & Download
sftp labuser@127.0.0.1
put sample.txt
get sample.txt /tmp/sample-copy.txt
sha256sum sample.txt /tmp/sample-copy.txt
