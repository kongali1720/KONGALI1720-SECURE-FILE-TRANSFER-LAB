#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

echo "[*] Cleaning junk..."
rm -f '**Security' 'B[Network' 'C{Protocol}' 'F' 'FTP' 'F[Authentication]' \
      'G{Access' 'J[Upload' 'K[Permission' 'No' 'SFTP' 'Yes' \
      *.png:Zone.Identifier 2>/dev/null || true
rm -rf directory_name 2>/dev/null || true

mkdir -p assets docs lab/ftp/server lab/ftp/client lab/ftp/files \
  lab/sftp/server lab/sftp/client lab/sftp/files \
  exercises/01-directory-setup exercises/02-ftp-connection \
  exercises/03-sftp-connection exercises/04-upload-download \
  exercises/05-permission-testing exercises/06-security-hardening \
  scripts evidence/screenshots reports wiki-ready tests .github/workflows

cat > .gitignore << 'EOF'
.DS_Store
Thumbs.db
.vscode/
.idea/
*.swp
__pycache__/
*.py[cod]
.venv/
venv/
*.log
*.tmp
tmp/
*.pem
*.key
.env
*.png:Zone.Identifier
EOF

cat > LICENSE << 'EOF'
MIT License

Copyright (c) 2026 KONGALI1720

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND.
EOF

cat > SECURITY.md << 'EOF'
# Security Policy

## Supported Versions
| Version | Supported |
|---------|-----------|
| main    | yes       |

## Reporting a Vulnerability
Educational lab. Report responsibly via email (not public issues).
Response within 7 days.

## Scope
In: lab scripts, docs, config templates.
Out: misuse outside authorized environments.

## Ethical Use
Authorized, educational, defensive testing only.
EOF

cat > README.md << 'EOF'
# KONGALI1720 - SECURE FILE TRANSFER LAB

FTP - SFTP - SSH - NETWORK SECURITY - HANDS-ON LAB

## About
Hands-on cybersecurity lab to explore, configure, test, and understand file
transfer technologies across Windows and Linux environments.

## Objectives
- Understand FTP and SFTP
- Learn client-server architecture
- Configure and test connections
- Perform upload/download
- Understand authentication
- Explore file permissions
- Analyze security risks
- Implement hardening
- Document experiments

## Stack
| Tech | Purpose |
|------|---------|
| Ubuntu/Linux | Lab server & CLI |
| Windows | Host/client |
| WSL 2 | Linux on Windows |
| FTP | Basic transfer |
| SFTP | Secure over SSH |
| OpenSSH | Remote access |
| Git/GitHub | VCS & docs |

## Structure
assets/ docs/ lab/ exercises/ scripts/ evidence/ reports/ tests/ wiki-ready/

## FTP vs SFTP
| Feature | FTP | SFTP |
|---------|-----|------|
| Encryption | no | yes |
| Auth | user/pass | SSH creds |
| Port | 21 | 22 |
| Security | Legacy | Preferred |

## Disclaimer
Educational & authorized lab only.
EOF

cat > assets/KONGALI1720-banner.png << 'EOF'
PLACEHOLDER - replace with real PNG banner (1280x320).
EOF
cat > assets/KONGALI1720-architecture.png << 'EOF'
PLACEHOLDER - replace with architecture diagram PNG.
EOF
cat > assets/KONGALI1720-ftp-diagram.png << 'EOF'
PLACEHOLDER - FTP control (21) + data (active/passive).
EOF
cat > assets/KONGALI1720-sftp-diagram.png << 'EOF'
PLACEHOLDER - SSH tunnel (22) carrying SFTP subsystem.
EOF

cat > docs/01-INTRODUCTION.md << 'EOF'
# 01 - Introduction
Hands-on lab to learn FTP/SFTP, client-server, auth, permissions, hardening.
Prereq: Windows + WSL2 Ubuntu, OpenSSH, basic CLI.
EOF

cat > docs/02-FTP-FUNDAMENTALS.md << 'EOF'
# 02 - FTP Fundamentals
- Control: port 21. Data: active(20) / passive(dynamic).
- Commands: USER PASS LIST RETR STOR DELE MKD RMD QUIT.
- Cleartext by default - use FTPS or SFTP.
EOF

cat > docs/03-SFTP-FUNDAMENTALS.md << 'EOF'
# 03 - SFTP Fundamentals
Runs over SSH (port 22). Encrypted.
sftp user@host
sftp> pwd / ls / put f / get f / exit
EOF

cat > docs/04-CLIENT-SERVER.md << 'EOF'
# 04 - Client-Server Model
Server: vsftpd/proftpd/sshd. Client: ftp/lftp/sftp/FileZilla/WinSCP.
SFTP flow: TCP 22 -> SSH handshake -> auth -> subsystem -> file ops.
EOF

cat > docs/05-AUTHENTICATION.md << 'EOF'
# 05 - Authentication
FTP: user/pass cleartext. SFTP: password or public key (recommended).
ssh-keygen -t ed25519 -C "lab@kongali1720"
ssh-copy-id user@host
EOF

cat > docs/06-FILE-PERMISSIONS.md << 'EOF'
# 06 - File Permissions
-rwxr-xr-- 1 user group size date file
Octal: 7=rwx 6=rw- 5=r-x 4=r-- 0=---. Common: 644 files, 755 dirs, 600 keys.
chmod 640 f; chown user:group f; umask 027; ls -l
EOF

cat > docs/07-HARDENING.md << 'EOF'
# 07 - Hardening
/etc/ssh/sshd_config:
PermitRootLogin no
PasswordAuthentication no
PubkeyAuthentication yes
AllowUsers labuser
MaxAuthTries 3
UFW: ufw allow 22/tcp && ufw enable.
EOF

cat > lab/ftp/server/README.md << 'EOF'
# FTP Server Lab
sudo apt install -y vsftpd
/etc/vsftpd.conf: anonymous_enable=NO local_enable=YES write_enable=YES
chroot_local_user=YES allow_writeable_chroot=YES pasv_enable=YES
pasv_min_port=40000 pasv_max_port=40100
EOF

cat > lab/ftp/client/README.md << 'EOF'
# FTP Client Lab
ftp 127.0.0.1 or lftp -u labuser 127.0.0.1. GUI: FileZilla/WinSCP.
EOF

cat > lab/ftp/files/README.md << 'EOF'
# FTP Test Files
Sample files for upload/download tests.
EOF

cat > lab/ftp/files/sample.txt << 'EOF'
KONGALI1720 FTP sample file.
EOF

cat > lab/sftp/server/README.md << 'EOF'
# SFTP Server Lab
sudo apt install -y openssh-server
sudo systemctl enable --now ssh
sudo adduser labuser
sudo mkdir -p /home/labuser/sftp/files
sudo chown labuser:labuser /home/labuser/sftp/files
EOF

cat > lab/sftp/client/README.md << 'EOF'
# SFTP Client Lab
sftp labuser@127.0.0.1
pwd lpwd ls lls cd lcd put get mkdir exit
EOF

cat > lab/sftp/files/README.md << 'EOF'
# SFTP Test Files
Sample files for upload/download tests.
EOF

cat > lab/sftp/files/sample.txt << 'EOF'
KONGALI1720 SFTP sample file.
EOF

cat > exercises/01-directory-setup/README.md << 'EOF'
# Exercise 01 - Directory Setup
mkdir -p ~/kongali-lab/{ftp,sftp}/{server,client,files}
find ~/kongali-lab -maxdepth 3
EOF

cat > exercises/02-ftp-connection/README.md << 'EOF'
# Exercise 02 - FTP Connection
1. Start vsftpd. 2. ftp 127.0.0.1. 3. Login. 4. ls, pwd.
EOF

cat > exercises/03-sftp-connection/README.md << 'EOF'
# Exercise 03 - SFTP Connection
sftp labuser@127.0.0.1
sftp> pwd; ls; exit
EOF

cat > exercises/04-upload-download/README.md << 'EOF'
# Exercise 04 - Upload & Download
sftp labuser@127.0.0.1
put sample.txt
get sample.txt /tmp/sample-copy.txt
sha256sum sample.txt /tmp/sample-copy.txt
EOF

cat > exercises/05-permission-testing/README.md << 'EOF'
# Exercise 05 - Permission Testing
touch /home/labuser/sftp/files/test.txt
chmod 600 /home/labuser/sftp/files/test.txt
ls -l /home/labuser/sftp/files/test.txt
EOF

cat > exercises/06-security-hardening/README.md << 'EOF'
# Exercise 06 - Security Hardening
Edit /etc/ssh/sshd_config, then:
sudo sshd -t && sudo systemctl restart ssh
sudo ufw allow 22/tcp && sudo ufw enable
EOF

cat > scripts/setup-lab.sh << 'EOF'
#!/usr/bin/env bash
set -euo pipefail
LAB_ROOT="${HOME}/kongali-lab"
mkdir -p "${LAB_ROOT}"/{ftp,sftp}/{server,client,files}
find "${LAB_ROOT}" -maxdepth 3 -print
EOF

cat > scripts/check-tools.sh << 'EOF'
#!/usr/bin/env bash
set -uo pipefail
check() { command -v "$1" >/dev/null 2>&1 && echo "[OK]  $1" || echo "[MISSING] $1"; }
for t in ssh sftp sshd ftp lftp ufw sha256sum; do check "$t"; done
ssh -V 2>&1 || true
EOF

cat > scripts/create-test-files.sh << 'EOF'
#!/usr/bin/env bash
set -euo pipefail
OUT_DIR="${1:-./lab/sftp/files}"
mkdir -p "${OUT_DIR}"
echo "KONGALI1720 Secure File Transfer Lab - sample." > "${OUT_DIR}/sample.txt"
dd if=/dev/urandom of="${OUT_DIR}/random.bin" bs=1M count=1 status=none
sha256sum "${OUT_DIR}/sample.txt" "${OUT_DIR}/random.bin"
EOF

chmod +x scripts/*.sh scaffold-lab.sh 2>/dev/null || true

cat > evidence/screenshots/README.md << 'EOF'
# Evidence Screenshots
Naming: 01-dir-tree.png 02-ftp-connect.png 03-sftp-connect.png
04-upload-download.png 05-permissions.png 06-hardening.png
EOF

cat > reports/report-template.md << 'EOF'
# KONGALI1720 Secure File Transfer Lab - Report
Author: <name>  Date: YYYY-MM-DD  Env: Win11 + WSL2 Ubuntu

## 1. Objective
## 2. Scope
## 3. Environment
## 4. Methodology
## 5. Results
### 5.1 FTP Test
### 5.2 SFTP Test
### 5.3 Permissions
### 5.4 Hardening
## 6. Findings
## 7. Recommendations
## 8. Evidence
## 9. Conclusion
EOF

cat > wiki-ready/Home.md << 'EOF'
# KONGALI1720 Secure File Transfer Lab - Wiki
- 01-Introduction
- 02-FTP-Fundamentals
- 03-SFTP-Fundamentals
- 04-Client-Server
- 05-Authentication
- 06-File-Permissions
- 07-Hardening
EOF

for f in 01-Introduction 02-FTP-Fundamentals 03-SFTP-Fundamentals 04-Client-Server 05-Authentication 06-File-Permissions 07-Hardening; do
  cp "docs/${f}.md" "wiki-ready/${f}.md" 2>/dev/null || true
done

cat > tests/test-structure.sh << 'EOF'
#!/usr/bin/env bash
set -e
fail=0
for d in docs lab/ftp/server lab/ftp/client lab/sftp/server lab/sftp/client \
         exercises scripts evidence/screenshots reports wiki-ready; do
  [ -d "$d" ] || { echo "MISSING: $d"; fail=1; }
done
for f in README.md LICENSE SECURITY.md .gitignore docs/01-INTRODUCTION.md \
         scripts/check-tools.sh reports/report-template.md; do
  [ -s "$f" ] || { echo "EMPTY/MISSING: $f"; fail=1; }
done
[ $fail -eq 0 ] && echo "Structure OK" || exit 1
EOF
chmod +x tests/test-structure.sh

cat > .github/workflows/validate.yml << 'EOF'
name: validate
on: [push, pull_request]
jobs:
  structure:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Check structure
        run: bash tests/test-structure.sh
EOF

echo
echo "=========== VERIFY ==========="
find . -path ./.git -prune -o -type f -print | sort
echo
echo "[DONE] Semua folder sudah terisi."
echo "[NEXT] git add -A && git commit -m 'feat: fill lab structure' && git push origin main"
