FROM ubuntu:20.04

# Prevent interactive prompts during build
ARG DEBIAN_FRONTEND=noninteractive
ENV TZ=Etc/UTC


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
    node -v && \
    # curl -fsSL https://www.mongodb.org/static/pgp/server-4.4.asc | apt-key add - && \
    # apt-key list && \
    # echo "deb [ arch=amd64,arm64 ] https://repo.mongodb.org/apt/ubuntu focal/mongodb-org/4.4 multiverse" | tee /etc/apt/sources.list.d/mongodb-org-4.4.list && \
    # apt-get update && \
    # apt-get install -y mongodb-org && \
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


