# Exercise 05 - Permission Testing

## Goal
Observe how Linux permissions affect file transfer.

## Steps
touch /home/labuser/sftp/files/test.txt
chmod 600 /home/labuser/sftp/files/test.txt
ls -l /home/labuser/sftp/files/test.txt

Try uploading as a different (non-owner) user and record the error.

## Matrix to Fill
| Perm | Owner | Group | Others | Result |
|------|-------|-------|--------|--------|
| 600  | rw    | -     | -      | ?      |
| 644  | rw    | r     | r      | ?      |
| 777  | rwx   | rwx   | rwx    | ?      |

## Evidence
Save ls -l and transfer logs.
