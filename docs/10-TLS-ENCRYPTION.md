# 10 - TLS and Encryption

## Where TLS Applies
- FTPS (FTP over TLS) - explicit (990) or implicit (21 + STARTTLS)
- HTTPS for web interfaces (FileZilla admin, etc.)

## Key Concepts
- Certificates bind identity to public key
- CA validation prevents MITM
- Cipher suites define strength

## Lab Commands
openssl s_client -connect host:990 -starttls ftp
openssl x509 -in cert.pem -noout -text

## Recommendation
Prefer SFTP for file transfer. Use FTPS only when FTP is mandated.
