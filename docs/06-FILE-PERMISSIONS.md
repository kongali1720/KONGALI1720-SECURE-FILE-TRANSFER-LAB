# 06 - File Permissions
-rwxr-xr-- 1 user group size date file
Octal: 7=rwx 6=rw- 5=r-x 4=r-- 0=---. Common: 644 files, 755 dirs, 600 keys.
chmod 640 f; chown user:group f; umask 027; ls -l
