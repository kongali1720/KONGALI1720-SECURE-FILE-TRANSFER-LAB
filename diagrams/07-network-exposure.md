
07 - Network Exposure
flowchart TB
    subgraph Internet
        ATT[Attacker]
    end

    subgraph Host["Lab Host"]
        FW[UFW Firewall]
        SSH[sshd :22]
        FTP[vsftpd :21]
        PASV[40000-40100]
    end

    subgraph Internal
        FS[(Filesystem)]
    end

    ATT -. blocked .-> FW
    FW -->|allow 22| SSH
    FW -->|allow 21 if enabled| FTP
    FW -->|allow 40000-40100| PASV
    SSH --> FS
    FTP --> FS
    PASV --> FTP

    style FW fill:#ffe0a0
    style ATT fill:#ffb0b0
