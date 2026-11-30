
08 - MITM Attack Scenario
sequenceDiagram
    autonumber
    participant C as Client
    participant M as Attacker
    participant S as Server

    rect rgb(255,220,220)
    Note over C,S: FTP - Vulnerable
    C->>M: USER labuser
    M->>S: USER labuser
    C->>M: PASS secret
    Note over M: Captures password
    M->>S: PASS secret
    S-->>M: 230 OK
    M-->>C: 230 OK
    end

    rect rgb(220,255,220)
    Note over C,S: SFTP - Protected
    C->>M: SSH encrypted payload
    Note over M: Cannot read
    M->>S: forward encrypted
    S-->>M: encrypted response
    M-->>C: forward encrypted
    Note over C: Host key mismatch warns
    end
