#!/bin/bash
set -e

   cat << EOF > /opt/genieacs/genieacs.env
GENIEACS_CWMP_ACCESS_LOG_FILE=/var/log/genieacs/genieacs-cwmp-access.log
GENIEACS_NBI_ACCESS_LOG_FILE=/var/log/genieacs/genieacs-nbi-access.log
GENIEACS_FS_ACCESS_LOG_FILE=/var/log/genieacs/genieacs-fs-access.log
GENIEACS_UI_ACCESS_LOG_FILE=/var/log/genieacs/genieacs-ui-access.log
GENIEACS_DEBUG_FILE=/var/log/genieacs/genieacs-debug.yaml
GENIEACS_EXT_DIR=/opt/genieacs/ext
GENIEACS_UI_JWT_SECRET=secret
EOF
    chown genieacs:genieacs /opt/genieacs/genieacs.env
    chown genieacs:genieacs /opt/genieacs -R
    chmod 600 /opt/genieacs/genieacs.env
    mkdir -p /var/log/genieacs
    chown genieacs:genieacs /var/log/genieacs
    # create systemd unit files
## CWMP
    cat << EOF > /etc/systemd/system/genieacs-cwmp.service
[Unit]
Description=GenieACS CWMP
After=network.target

[Service]
User=genieacs
EnvironmentFile=/opt/genieacs/genieacs.env
ExecStart=/usr/bin/genieacs-cwmp

[Install]
WantedBy=default.target
EOF

## NBI
    cat << EOF > /etc/systemd/system/genieacs-nbi.service
[Unit]
Description=GenieACS NBI
After=network.target
 
[Service]
User=genieacs
EnvironmentFile=/opt/genieacs/genieacs.env
ExecStart=/usr/bin/genieacs-nbi
 
[Install]
WantedBy=default.target
EOF

## FS
    cat << EOF > /etc/systemd/system/genieacs-fs.service
[Unit]
Description=GenieACS FS
After=network.target
 
[Service]
User=genieacs
EnvironmentFile=/opt/genieacs/genieacs.env
ExecStart=/usr/bin/genieacs-fs
 
[Install]
WantedBy=default.target
EOF

## UI
    cat << EOF > /etc/systemd/system/genieacs-ui.service
[Unit]
Description=GenieACS UI
After=network.target
 
[Service]
User=genieacs
EnvironmentFile=/opt/genieacs/genieacs.env
ExecStart=/usr/bin/genieacs-ui
 
[Install]
WantedBy=default.target
EOF

# config logrotate
 cat << EOF > /etc/logrotate.d/genieacs
/var/log/genieacs/*.log /var/log/genieacs/*.yaml {
    daily
    rotate 30
    compress
    delaycompress
    dateext
}
EOF

cp -r /var/frontend/* /usr/lib/node_modules/genieacs/
# Pastikan folder data dimiliki genieacs
chown -R genieacs:genieacs /var/lib/mongodb
# Hapus lock file jika ada sisa crash sebelumnya
rm -f /var/lib/mongodb/mongod.lock

# Jalankan mongod sebagai user genieacs
sudo -u genieacs mongod --dbpath /var/lib/mongodb --bind_ip_all --fork --logpath /var/log/genieacs/mongodb.log

# mongod --fork --logpath /var/log/genieacs/mongodb.log --dbpath /var/lib/mongodb --bind_ip_all

# Gunakan 'exec' untuk memastikan sinyal shutdown Docker ditangani dengan benar
# Jalankan semua service sebagai user 'genieacs' menggunakan sudo -u
genieacs-cwmp &
genieacs-nbi &
genieacs-fs &
genieacs-ui &
# ip route add 10.0.0.0/24 via 192.168.1.1 dev eth1

# Di dalam docker-entrypoint.sh Anda
if [ -d "/usr/lib/node_modules/genieacs/db" ]; then
    echo "Melakukan restore database..."
    # Pastikan host 'genieacs_mongo' sesuai dengan nama service di docker-compose
    mongorestore --host localhost --db genieacs --drop /usr/lib/node_modules/genieacs/db || echo "Restore gagal, lanjut..."
fi

# Menjaga entrypoint tetap hidup agar container tidak keluar
wait -n

exec "$@"
