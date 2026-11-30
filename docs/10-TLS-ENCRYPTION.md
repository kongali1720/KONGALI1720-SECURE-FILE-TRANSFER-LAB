
10 - TLS and Encryption
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: ClientHello
    S-->>C: ServerHello + Cert
    C->>S: KeyExchange
    S-->>C: Finished
See diagrams/09-tls-handshake.md.
