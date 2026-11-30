# Integrity Verification

## Objective
Verify that transferred files have not changed unexpectedly.

## SHA-256
A cryptographic hash function generates a fixed-length digest from input data.

## Workflow
1. Hash the source file.
2. Transfer or copy the file.
3. Hash the destination.
4. Compare values.
5. Record the result.

## Tampering Simulation
Modify only a temporary test copy. Generate its hash again and compare against the original.

## Current Lab Validation
The initial test set produced:
- 2 file-copy integrity checks passed
- 2 controlled tampering checks passed
- 0 failures

## Important
A hash alone does not prove who created a file. For authenticity, use trusted signatures or authenticated provenance.
