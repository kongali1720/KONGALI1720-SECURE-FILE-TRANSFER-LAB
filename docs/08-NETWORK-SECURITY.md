# 08 - Network Security

## Scope
Understand exposure of FTP (21) and SFTP (22) on a lab network.

## Key Concepts
- Attack surface = open ports + services
- Segmentation = isolate lab from production
- Monitoring = detect anomalous traffic

## Tools
ss -tlnp
nmap -sV -p 21,22 127.0.0.1
tcpdump -i any port 22
ufw status verbose

## Hardening
- Bind services to localhost when possible
- Restrict source IPs with firewall rules
- Disable FTP entirely if SFTP suffices

## Evidence
Save scans and firewall rules under evidence/logs/.
