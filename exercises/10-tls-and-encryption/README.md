
Exercise 10 - TLS and Encryption
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: ClientHello
    S-->>C: Certificate
    C->>C: Verify chain
    C->>S: Finished
