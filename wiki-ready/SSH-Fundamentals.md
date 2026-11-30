
SSH Fundamentals
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: TCP 22
    S-->>C: banner
    C->>S: KEXINIT
    S-->>C: KEXINIT
    C->>S: NEWKEYS
    S-->>C: NEWKEYS
    C->>S: auth
    S-->>C: OK
