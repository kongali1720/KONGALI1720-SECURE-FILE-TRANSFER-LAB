# 06 - File Permissions

## Linux Permission Model
-rwxr-xr--  1 user group  size  date  file
 |  |  |
 |  |  +-- others
 |  +----- group
 +-------- owner

## Numeric (Octal)
| Value | Permission |
|-------|------------|
| 7 | rwx |
| 6 | rw- |
| 5 | r-x |
| 4 | r-- |
| 0 | --- |

Common: 644 files, 755 dirs, 600 private keys.

## Commands
chmod 640 file.txt
chown user:group file.txt
umask 027
ls -l

## Lab Notes
See exercises/05-permission-testing/.
