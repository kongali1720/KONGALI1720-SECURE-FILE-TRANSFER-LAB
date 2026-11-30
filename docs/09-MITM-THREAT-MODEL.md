# 09 - MITM Threat Model

## What is MITM?
Man-in-the-Middle: attacker intercepts traffic between client and server.

## FTP Risk
- Credentials and files sent in cleartext
- Trivial to sniff on shared networks

## SFTP Protection
- SSH provides encryption + host key verification
- Mitigates passive sniffing; still verify host keys

## Threat Model Template
| Asset | Threat | Likelihood | Impact | Mitigation |
|-------|--------|------------|--------|------------|
| FTP creds | Sniffing | High | High | Use SFTP/FTPS |
| SFTP session | MITM | Low | High | Verify host key |
| Keys | Theft | Medium | High | Passphrase + 600 |

## Lab Exercise
Use lab/mitm/scenarios/ to simulate and document observations.
