
Lab Overview
flowchart TB
    subgraph Learn
      L1[FTP] 
      L2[SFTP]
      L3[SSH]
    end
    subgraph Do
      D1[Connect]
      D2[Transfer]
      D3[Assess]
      D4[Harden]
    end
    subgraph Prove
      P1[Logs]
      P2[Manifest]
      P3[Report]
    end
    Learn --> Do --> Prove
