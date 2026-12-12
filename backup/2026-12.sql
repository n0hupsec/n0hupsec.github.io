-- fstab snapshot, host db01.corp.local, 2026-12-11
UUID=4f2a-91c3-77b0  /               ext4   defaults,noatime               0 1
/dev/sdb1            /srv/data       ext4   defaults,noexec,nosuid         0 2
//fileserver01.corp.local/share  /mnt/share  cifs  credentials=/etc/cifs.creds,uid=1000  0 0
tmpfs                /run/user/1000  tmpfs  rw,nosuid,nodev,size=2G        0 0
/mnt/backups\040diarios  /srv/backup  none   bind                           0 0