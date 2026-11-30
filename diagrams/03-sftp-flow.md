
03 - SFTP Flow
sequenceDiagram
    autonumber
    participant C as sftp client
    participant S as sshd
    participant Sub as sftp-server
    participant F as Filesystem

    C->>S: TCP connect :22
    S-->>C: SSH banner
    C->>S: KEXINIT
    S-->>C: KEXINIT
    Note over C,S: Key Exchange (curve25519)
    C->>S: NEWKEYS
    S-->>C: NEWKEYS
    Note over C,S: Encrypted channel established
    C->>S: Service request: ssh-userauth
    C->>S: Public key auth
    S-->>C: Success
    C->>S: Channel open: session
    C->>S: Subsystem request: sftp
    S->>Sub: spawn sftp-server
    C->>Sub: SSH_FXP_INIT
    Sub-->>C: SSH_FXP_VERSION
    C->>Sub: SSH_FXP_OPEN file.txt
    Sub->>F: open
    F-->>Sub: handle
    Sub-->>C: SSH_FXP_HANDLE
    C->>Sub: SSH_FXP_READ
    Sub->>F: read
    F-->>Sub: data
    Sub-->>C: SSH_FXP_DATA
    C->>Sub: SSH_FXP_CLOSE
    Sub-->>C: SSH_FXP_STATUS OK
