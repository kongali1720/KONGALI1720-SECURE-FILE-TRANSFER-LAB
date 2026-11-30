sequenceDiagram
    autonumber
    participant C as FTP Client
    participant S as vsftpd
    participant F as Filesystem
    participant L as Logs

    C->>S: TCP connect :21
    S-->>C: 220 Ready
    C->>S: USER labuser
    S-->>C: 331 Password required
    C->>S: PASS ******
    Note over C,S: CLEARTEXT - sniffable
    S-->>C: 230 Logged in
    C->>S: PASV
    S-->>C: 227 Entering Passive (ip,port)
    C->>S: TCP connect data port
    C->>S: LIST
    S->>F: read dir
    F-->>S: entries
    S-->>C: 150 Opening data
    S-->>C: 226 Transfer complete
    C->>S: STOR file.txt
    S->>F: write file
    S-->>C: 226 OK
    S->>L: log commands
    C->>S: QUIT
    S-->>C: 221 Bye
