
06 - Permission Model
flowchart TD
    A[Access Request] --> B{Who?}
    B -- Owner --> C{Owner bits}
    B -- Group member --> D{Group bits}
    B -- Other --> E{Other bits}

    C --> C1[rwx?]
    D --> D1[rwx?]
    E --> E1[rwx?]

    C1 -- r --> R1[Read OK]
    C1 -- w --> W1[Write OK]
    C1 -- x --> X1[Execute OK]
    C1 -- none --> DENY1[Deny]

    D1 -- r --> R2[Read OK]
    D1 -- w --> W2[Write OK]
    D1 -- x --> X2[Execute OK]
    D1 -- none --> DENY2[Deny]

    E1 -- r --> R3[Read OK]
    E1 -- w --> W3[Write OK]
    E1 -- x --> X3[Execute OK]
    E1 -- none --> DENY3[Deny]

    subgraph Octal["Octal Reference"]
        O1[7 = rwx]
        O2[6 = rw-]
        O3[5 = r-x]
        O4[4 = r--]
        O5[0 = ---]
    end
