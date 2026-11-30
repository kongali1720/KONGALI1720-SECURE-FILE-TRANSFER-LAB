
04 - SSH Handshake Detail
flowchart TD
    A[TCP Connect :22] --> B[Protocol Version Exchange]
    B --> C[Algorithm Negotiation KEXINIT]
    C --> D[Key Exchange DH/ECDH]
    D --> E[Server Host Key Verify]
    E --> F{Host key trusted?}
    F -- No --> G[WARNING / Abort]
    F -- Yes --> H[Derive Session Keys]
    H --> I[Encrypted Channel]
    I --> J[User Authentication]
    J --> K{Auth Method}
    K -- Password --> L[Password Auth]
    K -- Public Key --> M[Signature Challenge]
    M --> N{Signature valid?}
    N -- No --> O[Auth Failed]
    N -- Yes --> P[Auth Success]
    L --> P
    P --> Q[Session Channel Open]
    Q --> R{Subsystem}
    R -- sftp --> S[sftp-server]
    R -- shell --> T[interactive shell]
    R -- exec --> U[command]
