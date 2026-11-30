# 01 - System Architecture

```mermaid
flowchart TB
    subgraph Host["Windows Host"]
        W[Windows 11]
        WSL[WSL2 Ubuntu]
        W --> WSL
    end

    subgraph Lab["Lab Environment"]
        SSH[sshd :22]
        FTP[vsftpd :21]
        PASV[Passive 40000-40100]
        FS[(Filesystem)]
        SSH --> FS
        FTP --> FS
        FTP --> PASV
    end

    subgraph Client["Client Tools"]
        SFTPC[sftp client]
        FTPC[ftp client]
        SSHKEY[ssh-keygen]
    end

    subgraph Evidence["Evidence Layer"]
        LOGS[(evidence/logs)]
        SHOTS[(evidence/screenshots)]
        MANIFEST[evidence-manifest.csv]
    end

    WSL --> SSH
    WSL --> FTP
    SFTPC -->|TCP 22 encrypted| SSH
    FTPC -->|TCP 21 cleartext| FTP
    SSHKEY -->|keys| SSH
    SSH --> LOGS
    FTP --> LOGS
    LOGS --> MANIFEST
    SHOTS --> MANIFEST
