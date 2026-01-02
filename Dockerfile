FROM ubuntu:20.04

# Prevent interactive prompts during build
# ENV DEBIAN_FRONTEND=noninteractive
# ENV GENIEACS_UI_JWT_SECRET=secret

# Install basic tools first
RUN apt-get update && apt-get install -y \
    gnupg \
    curl \
    lsb-release \
    iputils-ping \
    iproute2 \
    net-tools 

# Install Node.js 20.x and MongoDB Tools
# We use a single layer to ensure environment variables are respected
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs && \
    curl -fsSL https://pgp.mongodb.com/server-7.0.asc | gpg --dearmor -o /usr/share/keyrings/mongodb-server-7.0.gpg && \
    echo "deb [ arch=amd64,arm64 signed-by=/usr/share/keyrings/mongodb-server-7.0.gpg ] https://repo.mongodb.org/apt/ubuntu focal/mongodb-org/7.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-7.0.list && \
    apt-get update && \
    apt-get install -y mongodb-org-shell mongodb-org-tools && \
    npm install -g genieacs@1.2.13 --unsafe-perm && \
    apt-get clean

# Setup Directories and User
RUN useradd --system --no-create-home --user-group genieacs || true && \
    mkdir -p /opt/genieacs /var/log/genieacs /var/frontend/genieacs /usr/lib/node_modules/genieacs/db && \
    chown -R genieacs:genieacs /opt/genieacs /var/log/genieacs /var/frontend/genieacs /usr/lib/node_modules/genieacs

# Copy your local modified files
COPY --chown=genieacs:genieacs genieacs /var/frontend/
COPY --chown=genieacs:genieacs genieacs-backup/genieacs /usr/lib/node_modules/genieacs/db 

# Setup Entrypoint for multi-network routing
COPY docker-entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
EXPOSE 3000 7547 7557 7567


