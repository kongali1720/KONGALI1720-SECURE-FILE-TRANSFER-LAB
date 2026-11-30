# 12 - Incident Response

## Phases
1. Preparation
2. Identification
3. Containment
4. Eradication
5. Recovery
6. Lessons Learned

## Lab Scenarios
- Unauthorized FTP login attempts
- Unexpected file changes (integrity alert)
- Suspicious SSH connections

## Quick Actions
sudo last -a | head
sudo grep 'Failed password' /var/log/auth.log
sudo ss -tlnp
sha256sum -c evidence-manifest.csv

## Evidence
Store timelines and logs under evidence/logs/.
