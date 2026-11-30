
13 - Lab Operations
stateDiagram-v2
    [*] --> Idle
    Idle --> Running: start
    Running --> Testing: exercise
    Testing --> Running: done
    Running --> Idle: stop
