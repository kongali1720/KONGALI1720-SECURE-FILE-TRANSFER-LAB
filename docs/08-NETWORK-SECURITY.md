
08 - Network Security
flowchart TB
    ATT[Attacker] -. blocked .-> FW[UFW]
    FW -->|22| SSH[sshd]
    FW -->|21| FTP[vsftpd]
    SSH --> FS[(FS)]
    FTP --> FS
See diagrams/07-network-exposure.md.
