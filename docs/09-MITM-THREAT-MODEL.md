
09 - MITM Threat Model
sequenceDiagram
    participant C as Client
    participant M as MITM
    participant S as Server
    C->>M: FTP creds
    Note over M: capture
    M->>S: forward
    C->>M: SFTP encrypted
    Note over M: opaque
See diagrams/08-mitm-attack.md.
