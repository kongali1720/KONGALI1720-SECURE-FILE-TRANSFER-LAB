# Security Assessment Checklist

## Authentication
- [ ] Root login disabled
- [ ] Password auth disabled when keys used
- [ ] MaxAuthTries <= 3
- [ ] Users restricted via AllowUsers

## Permissions
- [ ] Home dirs 750 or stricter
- [ ] Private keys 600
- [ ] No world-writable files in lab
- [ ] umask 027 set

## Network
- [ ] Only required ports open
- [ ] UFW enabled
- [ ] Services bound to localhost where possible

## Logging
- [ ] auth.log monitored
- [ ] auditd enabled
- [ ] Evidence manifest verified
