#!/bin/bash
set -e

# 1. Setup the environment directory and log files
mkdir -p /opt/genieacs /var/log/genieacs
if [ -d "/var/frontend" ]; then
    cp -r /var/frontend/* /usr/lib/node_modules/genieacs/ 2>/dev/null || true
fi

# Export variables so the background binaries can read them
export GENIEACS_MONGODB_CONNECTION_URL="mongodb://mongo:27017/genieacs?authSource=admin"
export GENIEACS_CWMP_ACCESS_LOG_FILE=/var/log/genieacs/genieacs-cwmp-access.log
export GENIEACS_NBI_ACCESS_LOG_FILE=/var/log/genieacs/genieacs-nbi-access.log
export GENIEACS_FS_ACCESS_LOG_FILE=/var/log/genieacs/genieacs-fs-access.log
export GENIEACS_UI_ACCESS_LOG_FILE=/var/log/genieacs/genieacs-ui-access.log
export GENIEACS_DEBUG_FILE=/var/log/genieacs/genieacs-debug.yaml
export GENIEACS_EXT_DIR=/opt/genieacs/ext
export GENIEACS_UI_JWT_SECRET=secret
# PERBAIKAN: Dipindahkan ke atas agar dibaca OLEH proses genieacs-ui saat dinyalakan
export GENIEACS_UI_PORT=3000

# 2. Run Database Restore if needed
if [ -d "/usr/lib/node_modules/genieacs/db" ]; then
    echo "Checking MongoDB connection for restore..."
    # Wait for the separate mongo container to be ready
    until mongo --host mongo:27017 --eval "db.adminCommand('ping')" --quiet; do
      echo "Waiting for remote MongoDB container..."
      sleep 2
    done
    echo "Melakukan restore database..."
    mongorestore --host mongo:27017 --db genieacs --drop /usr/lib/node_modules/genieacs/db || echo "Restore gagal, lanjut..."
fi

# 3. Start GenieACS core processes in the background
echo "Starting GenieACS services..."
genieacs-cwmp &
genieacs-nbi &
genieacs-fs &
genieacs-ui &

# 4. Correct way to keep container alive and handle stop signals properly
trap "kill 0" EXIT
while true; do
    sleep 60
done
#!/bin/bash
set -e

# 1. Setup the environment directory and log files
mkdir -p /opt/genieacs /var/log/genieacs
if [ -d "/var/frontend" ]; then
    cp -r /var/frontend/* /usr/lib/node_modules/genieacs/ 2>/dev/null || true
fi

# Export variables so the background binaries can read them
export GENIEACS_MONGODB_CONNECTION_URL="mongodb://mongo:27017/genieacs?authSource=admin"
export GENIEACS_CWMP_ACCESS_LOG_FILE=/var/log/genieacs/genieacs-cwmp-access.log
export GENIEACS_NBI_ACCESS_LOG_FILE=/var/log/genieacs/genieacs-nbi-access.log
export GENIEACS_FS_ACCESS_LOG_FILE=/var/log/genieacs/genieacs-fs-access.log
export GENIEACS_UI_ACCESS_LOG_FILE=/var/log/genieacs/genieacs-ui-access.log
export GENIEACS_DEBUG_FILE=/var/log/genieacs/genieacs-debug.yaml
export GENIEACS_EXT_DIR=/opt/genieacs/ext
export GENIEACS_UI_JWT_SECRET=secret
# PERBAIKAN: Dipindahkan ke atas agar dibaca OLEH proses genieacs-ui saat dinyalakan
export GENIEACS_UI_PORT=3000

# 2. Run Database Restore if needed
if [ -d "/usr/lib/node_modules/genieacs/db" ]; then
    echo "Checking MongoDB connection for restore..."
    # Wait for the separate mongo container to be ready
    until mongo --host mongo:27017 --eval "db.adminCommand('ping')" --quiet; do
      echo "Waiting for remote MongoDB container..."
      sleep 2
    done
    echo "Melakukan restore database..."
    mongorestore --host mongo:27017 --db genieacs --drop /usr/lib/node_modules/genieacs/db || echo "Restore gagal, lanjut..."
fi

cp -r /var/frontend/* /usr/lib/node_modules/genieacs/

# 3. Start GenieACS core processes in the background
echo "Starting GenieACS services..."
genieacs-cwmp &
genieacs-nbi &
genieacs-fs &
genieacs-ui &

# 4. Correct way to keep container alive and handle stop signals properly
trap "kill 0" EXIT
while true; do
    sleep 60
done
