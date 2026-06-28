#!/bin/bash
set -e

# 1. Setup system runtime directory environments
mkdir -p /opt/genieacs /var/log/genieacs /opt/genieacs/ext

# Export configurations so the background GenieACS binaries can read them
export GENIEACS_MONGODB_CONNECTION_URL="mongodb://mongo:27017/genieacs?authSource=admin"
export GENIEACS_CWMP_ACCESS_LOG_FILE=/var/log/genieacs/genieacs-cwmp-access.log
export GENIEACS_NBI_ACCESS_LOG_FILE=/var/log/genieacs/genieacs-nbi-access.log
export GENIEACS_FS_ACCESS_LOG_FILE=/var/log/genieacs/genieacs-fs-access.log
export GENIEACS_UI_ACCESS_LOG_FILE=/var/log/genieacs/genieacs-ui-access.log
export GENIEACS_DEBUG_FILE=/var/log/genieacs/genieacs-debug.yaml
export GENIEACS_EXT_DIR=/opt/genieacs/ext
export GENIEACS_UI_JWT_SECRET=secret
export GENIEACS_UI_PORT=3000

# Write the environment file back to disk to preserve legacy backup compliance
cat << EOF > /opt/genieacs/genieacs.env
GENIEACS_CWMP_ACCESS_LOG_FILE=$GENIEACS_CWMP_ACCESS_LOG_FILE
GENIEACS_NBI_ACCESS_LOG_FILE=$GENIEACS_NBI_ACCESS_LOG_FILE
GENIEACS_FS_ACCESS_LOG_FILE=$GENIEACS_FS_ACCESS_LOG_FILE
GENIEACS_UI_ACCESS_LOG_FILE=$GENIEACS_UI_ACCESS_LOG_FILE
GENIEACS_DEBUG_FILE=$GENIEACS_DEBUG_FILE
GENIEACS_EXT_DIR=$GENIEACS_EXT_DIR
GENIEACS_UI_JWT_SECRET=$GENIEACS_UI_JWT_SECRET
GENIEACS_UI_PORT=$GENIEACS_UI_PORT
EOF

chmod 600 /opt/genieacs/genieacs.env
chown -R genieacs:genieacs /opt/genieacs /var/log/genieacs

# 2. Inject your custom UI web dashboard assets into the correct Node folder
if [ -d "/var/frontend" ] && [ "$(ls -A /var/frontend)" ]; then
    echo "Syncing custom frontend modifications..."
    cp -r /var/frontend/* /usr/local/lib/node_modules/genieacs/ 2>/dev/null || true
fi

# 3. Handle Automated Local Database Restoration
if [ -d "/usr/local/lib/node_modules/genieacs/db" ]; then
    echo "Checking MongoDB connection for local backup restoration..."
    # Loop connection query to ensure the separate mongo service container is online
    until mongo --host mongo:27017 --eval "db.adminCommand('ping')" --quiet &>/dev/null; do
      echo "Waiting for remote MongoDB container to accept connections..."
      sleep 2
    done
    echo "Connection verified! Performing automated database restore..."
    mongorestore --host mongo:27017 --db genieacs --drop /usr/local/lib/node_modules/genieacs/db || echo "Restore failed or skipped, proceeding..."
fi

# 4. Start GenieACS binaries under the secure system user account
echo "Launching all GenieACS core processes..."
sudo -u genieacs /usr/local/bin/genieacs-cwmp &
sudo -u genieacs /usr/local/bin/genieacs-nbi &
sudo -u genieacs /usr/local/bin/genieacs-fs &
sudo -u genieacs /usr/local/bin/genieacs-ui &

# 5. Keep container online cleanly and capture shutdown instructions (SIGTERM)
trap "kill 0" EXIT
while true; do
    sleep 60
done
