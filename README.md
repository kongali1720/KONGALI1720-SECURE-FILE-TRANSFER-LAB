<p align="center">
  <img src="https://raw.githubusercontent.com/kongali1720/kongali1720/main/kongali1720-github-profile-banner.png" width="100%" alt="KONGALI1720 Cybersecurity and Engineering Banner">
</p>

<h1 align="center">🔐 KONGALI1720 — SECURE FILE TRANSFER LAB</h1>

<p align="center">
  <b>BUILD · SECURE · TRANSFER · VERIFY</b><br />
  A hands-on learning lab for FTP, SFTP, client-server file transfer, authentication, permissions, and security hardening.
</p>

<p align="center">
  <a href="https://github.com/kongali1720/KONGALI1720-SECURE-FILE-TRANSFER-LAB"><img src="https://img.shields.io/github/stars/kongali1720/KONGALI1720-SECURE-FILE-TRANSFER-LAB?style=for-the-badge&logo=github&color=limegreen" alt="GitHub stars" /></a>
  <a href="https://github.com/kongali1720/KONGALI1720-SECURE-FILE-TRANSFER-LAB/network/members"><img src="https://img.shields.io/github/forks/kongali1720/KONGALI1720-SECURE-FILE-TRANSFER-LAB?style=for-the-badge&logo=github" alt="GitHub forks" /></a>
  <a href="https://github.com/kongali1720/KONGALI1720-SECURE-FILE-TRANSFER-LAB/issues"><img src="https://img.shields.io/github/issues/kongali1720/KONGALI1720-SECURE-FILE-TRANSFER-LAB?style=for-the-badge" alt="GitHub issues" /></a>
  <a href="https://github.com/kongali1720/KONGALI1720-SECURE-FILE-TRANSFER-LAB/commits/main"><img src="https://img.shields.io/github/last-commit/kongali1720/KONGALI1720-SECURE-FILE-TRANSFER-LAB?style=for-the-badge" alt="Last commit" /></a>
  <img src="https://img.shields.io/badge/FTP-Legacy%20Protocol-orange?style=for-the-badge" alt="FTP" />
  <img src="https://img.shields.io/badge/SFTP-SSH%20Secure%20Transfer-brightgreen?style=for-the-badge" alt="SFTP" />
  <img src="https://img.shields.io/badge/Linux-WSL%20Lab-blue?style=for-the-badge&logo=linux" alt="Linux lab" />
</p>

---

## 📌 About the Project

KONGALI1720-SECURE-FILE-TRANSFER-LAB is an educational, hands-on repository for exploring file transfer protocols and their security implications in a controlled lab environment.

It introduces traditional FTP and SSH-based SFTP, then guides learners through connections, authentication, file permissions, upload/download workflows, security checks, hardening, and evidence-based reporting.

> **Scope:** Learning and defensive testing only. Perform exercises only against systems you own or have explicit permission to test.

---

## 🎯 Learning Objectives

- Understand FTP and SFTP fundamentals and protocol differences.
- Learn the client-server model and file-transfer workflow.
- Practice authorized authentication and access-control checks.
- Inspect Linux ownership and permission modes.
- Upload, download, and verify sample files.
- Identify insecure configuration patterns and apply hardening.
- Capture evidence and document assessment results.

---

## 🖼️ Lab Visuals

<div align="center">

### Secure File Transfer Lab Architecture

![Secure File Transfer Lab architecture](https://github.com/kongali1720/KONGALI1720-SECURE-FILE-TRANSFER-LAB/raw/main/Secure%20FTP%20and%20SFTP%20Lab%20Architecture.png)

### Secure File Transfer Lab Overview

![Secure File Transfer Lab overview](https://github.com/kongali1720/KONGALI1720-SECURE-FILE-TRANSFER-LAB/raw/main/Secure%20File%20Transfer%20Lab%20Architecture.png)

### FTP and SFTP Workflow Infographic

![FTP and SFTP workflow infographic](https://github.com/kongali1720/KONGALI1720-SECURE-FILE-TRANSFER-LAB/raw/main/Secure%20File%20Transfer%20Lab%20Infographic.png)

### FTP Flow

![FTP lab workflow diagram](https://github.com/kongali1720/KONGALI1720-SECURE-FILE-TRANSFER-LAB/raw/main/Secure%20File%20Transfer%20Lab%20Infographic01.png)

### SFTP Flow and Neon Banner

![SFTP lab workflow diagram](https://github.com/kongali1720/KONGALI1720-SECURE-FILE-TRANSFER-LAB/raw/main/Neon%20GitHub%20Secure%20Transfer%20Lab01.png)

</div>

## ⚖️ FTP vs SFTP

| Feature | FTP | SFTP |
|---|---|---|
| Protocol family | FTP | SSH File Transfer Protocol |
| Default port | TCP 21 (control; data channel behavior varies) | TCP 22 by default |
| Encryption by default | No | Yes, via SSH transport |
| Credentials/data protection | Not encrypted in traditional FTP | Protected in transit by SSH |
| Connection model | Separate control/data connections | SSH connection |

> **Note:** FTP and SFTP are distinct protocols. SFTP is not FTP with TLS. FTPS is a separate FTP extension that adds TLS.

---

## 🧭 Lab Workflow

```mermaid
flowchart TD
    A[Start Lab] --> B[Inspect Directories and Tools]
    B --> C{Transfer Protocol}
    C --> D[FTP Exercise]
    C --> E[SFTP Exercise]
    D --> F[Authentication and Permissions]
    E --> F
    F --> G[Upload / Download]
    G --> H[Verify File Integrity]
    H --> I[Security Hardening]
    I --> J[Capture Evidence and Report]
```

---

## 📂 Repository Structure

```text
KONGALI1720-SECURE-FILE-TRANSFER-LAB/
├── README.md
├── LICENSE
├── SECURITY.md
├── .gitignore
├── assets/
│   ├── KONGALI1720-banner.png
│   ├── KONGALI1720-architecture.png
│   ├── KONGALI1720-ftp-diagram.png
│   ├── KONGALI1720-sftp-diagram.png
│   └── ASSET-GUIDE.md
├── docs/
│   ├── 01-INTRODUCTION.md
│   ├── 02-FTP-FUNDAMENTALS.md
│   ├── 03-SFTP-FUNDAMENTALS.md
│   ├── 04-CLIENT-SERVER.md
│   ├── 05-AUTHENTICATION.md
│   ├── 06-FILE-PERMISSIONS.md
│   ├── 07-HARDENING.md
│   └── security/
│       ├── SECURITY-ASSESSMENT-CHECKLIST.md
│       └── ASSESSMENT-REPORT-TEMPLATE.md
├── lab/
│   ├── ftp/{server,client,files}/
│   └── sftp/{server,client,files}/
├── exercises/
│   ├── 01-directory-setup/
│   ├── 02-ftp-connection/
│   ├── 03-sftp-connection/
│   ├── 04-upload-download/
│   ├── 05-permission-testing/
│   └── 06-security-hardening/
├── scripts/
│   ├── setup-lab.sh
│   ├── check-tools.sh
│   ├── create-test-files.sh
│   └── evidence_manifest.py
├── tests/
├── evidence/screenshots/
└── reports/report-template.md
```

---

## 🚀 Quick Start

### 1. Clone the repository

```bash
git clone https://github.com/kongali1720/KONGALI1720-SECURE-FILE-TRANSFER-LAB.git
cd KONGALI1720-SECURE-FILE-TRANSFER-LAB
```

### 2. Check required tools

```bash
bash scripts/check-tools.sh
```

### 3. Prepare lab directories

```bash
bash scripts/setup-lab.sh
```

### 4. Generate sample test files

```bash
bash scripts/create-test-files.sh
```

> Review scripts before executing. Service installation or system configuration changes may require administrator privileges and should only be done in a disposable or controlled environment.

---

## 🧪 Exercises

| Exercise | Focus | Guide |
|---|---|---|
| 01 | Directory Setup | `exercises/01-directory-setup/` |
| 02 | FTP Connection | `exercises/02-ftp-connection/` |
| 03 | SFTP Connection | `exercises/03-sftp-connection/` |
| 04 | Upload & Download | `exercises/04-upload-download/` |
| 05 | Permission Testing | `exercises/05-permission-testing/` |
| 06 | Security Hardening | `exercises/06-security-hardening/` |

Each exercise includes objectives, steps, and space to record observations. Keep testing inside the lab scope.

---

## 🔒 Security Topics

- FTP plaintext risk and legacy protocol exposure
- SSH host-key checking and authentication
- Password and SSH-key hygiene
- Least privilege and directory permissions
- Service exposure and firewall rules
- Secure configuration and updates
- Logging, evidence handling, and incident response
- Security assessment findings and remediation tracking

See [SECURITY.md](SECURITY.md) and `docs/security/` for project security guidance and assessment templates.

---

## 📑 Evidence and Reporting

Store screenshots and other lab evidence under `evidence/screenshots/`.

Use [report-template.md](reports/report-template.md) to document the environment, procedure, results, findings, and remediation.

Where supported, generate a manifest with file sizes and SHA-256 hashes using the evidence manifest utility in `scripts/`.

---

## 📚 Documentation Index

| Document | Contents |
|---|---|
| [Introduction](docs/01-INTRODUCTION.md) | Scope, objectives, and lab overview |
| [FTP Fundamentals](docs/02-FTP-FUNDAMENTALS.md) | FTP protocol basics and behavior |
| [SFTP Fundamentals](docs/03-SFTP-FUNDAMENTALS.md) | SFTP over SSH concepts |
| [Client-Server](docs/04-CLIENT-SERVER.md) | Client/server roles and transfer workflow |
| [Authentication](docs/05-AUTHENTICATION.md) | Credentials, SSH keys, and access control |
| [File Permissions](docs/06-FILE-PERMISSIONS.md) | Ownership and permission concepts |
| [Hardening](docs/07-HARDENING.md) | Defensive configuration recommendations |

---

## 📋 Security Assessment

Use the assessment checklist and report template to review lab security posture. Record evidence for each observation and clearly distinguish verified findings from assumptions.

---

## 🧰 Tools

The helper scripts are intended to check basic dependencies, create lab directories, and create harmless sample files.

The lab may optionally use an FTP client/server and OpenSSH SFTP components depending on the exercise and local environment.

---

## 🤝 Contributing

Issues, documentation improvements, exercise ideas, and defensive lab enhancements are welcome. Please keep submissions educational, reproducible, and within authorized environments.

---

## ⚠️ Disclaimer

This repository is for education and authorized defensive testing. Do not use these materials against systems, accounts, networks, or files without permission. The project is provided as-is, without warranties.

---

## 👤 Author

**KONGALI1720**

- GitHub: [@kongali1720](https://github.com/kongali1720)
- Repository: [Secure File Transfer Lab](https://github.com/kongali1720/KONGALI1720-SECURE-FILE-TRANSFER-LAB)

---

<p align="center">
  <strong>BUILD · SECURE · TRANSFER · VERIFY</strong><br />
  <sub>KONGALI1720 Secure File Transfer Lab</sub>
</p>

---


<div align="center">

<a href="https://www.paypal.com/paypalme/bungtempong99">
<img src="https://img.shields.io/badge/☕-Support_Development-FFDD00?style=for-the-badge&logo=buymeacoffee&logoColor=000000">
</a>

</div>

Your support helps sustain development, improve documentation,
maintain existing projects, build new tools, and dedicate more time
to open-source work.

---

<div align="center">

### BUILD · SECURE · ANALYZE · INNOVATE

**KONGALI1720 — Open Source Ecosystem**

</div>

