
05 - Authentication Flow
flowchart LR
    subgraph FTP["FTP Auth"]
        F1[USER] --> F2[PASS cleartext]
        F2 --> F3{Valid?}
        F3 -- Yes --> F4[230 OK]
        F3 -- No --> F5[530 Login incorrect]
    end

    subgraph SSH["SSH Auth"]
        S1[Client offers key] --> S2[Server checks authorized_keys]
        S2 --> S3{Key listed?}
        S3 -- No --> S4[Reject]
        S3 -- Yes --> S5[Challenge signature]
        S5 --> S6{Valid?}
        S6 -- No --> S4
        S6 -- Yes --> S7[Accept]
    end

    style FTP fill:#ffe0e0
    style SSH fill:#e0ffe0
