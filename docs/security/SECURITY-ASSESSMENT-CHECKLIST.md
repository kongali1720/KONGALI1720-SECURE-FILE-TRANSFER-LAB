# Secure File Transfer Security Assessment Checklist

## 1. Scope and Authorization
- [ ] Confirm written authorization
- [ ] Identify approved systems and IP ranges
- [ ] Define testing scope and exclusions
- [ ] Establish testing window
- [ ] Record emergency contacts

## 2. Authentication
- [ ] Verify password policy
- [ ] Review SSH key authentication
- [ ] Disable unused accounts
- [ ] Review privileged accounts
- [ ] Verify access revocation procedures

## 3. FTP Security
- [ ] Determine whether FTP is still required
- [ ] Verify plaintext credentials are not used in production
- [ ] Restrict access to authorized networks
- [ ] Review anonymous access configuration
- [ ] Prefer encrypted transfer alternatives

## 4. SFTP and SSH
- [ ] Review SSH protocol configuration
- [ ] Disable obsolete algorithms
- [ ] Review key permissions
- [ ] Restrict administrative access
- [ ] Verify server host keys

## 5. File Permissions
- [ ] Review directory ownership
- [ ] Check least-privilege permissions
- [ ] Verify upload directory isolation
- [ ] Check for unintended executable files
- [ ] Review sensitive-file access

## 6. Encryption
- [ ] Verify encryption in transit
- [ ] Review TLS configuration where applicable
- [ ] Check certificate expiration
- [ ] Validate secure key storage

## 7. Integrity Verification
- [ ] Generate SHA-256 hashes
- [ ] Verify transferred-file hashes
- [ ] Record integrity results
- [ ] Preserve original evidence
- [ ] Document detected modifications

## 8. Logging and Monitoring
- [ ] Review authentication logs
- [ ] Review transfer logs
- [ ] Check failed-login monitoring
- [ ] Establish alerting procedures
- [ ] Record timestamps in UTC

## 9. Incident Response
- [ ] Document suspicious activity
- [ ] Preserve logs and evidence
- [ ] Isolate affected systems when required
- [ ] Identify responsible incident handler
- [ ] Record containment and recovery actions

## 10. Final Report
- [ ] Document assessment scope
- [ ] Record findings and severity
- [ ] Include supporting evidence
- [ ] Document remediation recommendations
- [ ] Verify remediation results

---

> This checklist is intended for authorized assessments and isolated lab environments.
> Do not test systems without permission.
