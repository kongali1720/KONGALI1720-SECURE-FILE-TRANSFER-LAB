# 13 - Lab Operations

## Daily Checks
- Service status: systemctl status ssh vsftpd
- Disk: df -h
- Logs: journalctl -u ssh --since today

## Weekly
- Review auth.log for anomalies
- Verify evidence manifest integrity
- Update packages

## Reset Lab
sudo systemctl restart ssh
sudo systemctl restart vsftpd
./scripts/setup-lab.sh

## Safety
Run scripts/lab-safety-check.sh before destructive tests.
