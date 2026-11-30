
09 - TLS Handshake (FTPS)
sequenceDiagram
    autonumber
    participant C as FTPS Client
    participant S as FTPS Server

    C->>S: ClientHello (ciphers, random)
    S-->>C: ServerHello + Certificate
    C->>C: Verify cert chain
    C->>S: Key exchange
    S-->>C: Finished
    C->>S: Finished
    Note over C,S: Encrypted channel
    C->>S: USER labuser
    C->>S: PASS ****** (encrypted)
    S-->>C: 230 OK
