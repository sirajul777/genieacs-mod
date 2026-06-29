# Gunakan 20.04 untuk menghindari error 'getaddrinfo thread failed'
FROM ubuntu:20.04

# Hindari prompt interaktif
ENV DEBIAN_FRONTEND=noninteractive

# 1. Install alat dasar
RUN apt-get update && apt-get install -y gnupg wget lsb-release sudo xz-utils

# 2. Tambah user genieacs
RUN useradd --system --no-create-home --user-group genieacs || true

# 3. Instalasi Node.js v20.19.6 Manual
RUN wget --no-check-certificate -O /tmp/node.tar.xz "https://nodejs.org/dist/v20.19.6/node-v20.19.6-linux-x64.tar.xz" && \
    [ $(stat -c%s /tmp/node.tar.xz) -gt 20000000 ] || (echo "File korup atau terpotong!" && exit 1) && \
    tar -xJf /tmp/node.tar.xz -C /usr/local --strip-components=1 && \
    rm /tmp/node.tar.xz && \
    node -v && npm -v

# 4. AKTIF: Install MongoDB Shell & Tools saja (Tanpa Engine Database-nya)
RUN wget --no-check-certificate -O /tmp/mongo.asc https://www.mongodb.org/static/pgp/server-4.4.asc && \
    gpg --dearmor < /tmp/mongo.asc > /etc/apt/trusted.gpg.d/mongodb-4.4.gpg && \
    echo "deb [ arch=amd64,arm64 ] https://repo.mongodb.org/apt/ubuntu focal/mongodb-org/4.4 multiverse" | tee /etc/apt/sources.list.d/mongodb-org-4.4.list && \
    apt-get update && \
    apt-get install -y mongodb-org-shell mongodb-org-tools && \
    rm /tmp/mongo.asc

# 5. Instalasi GenieACS
RUN npm install -g genieacs@1.2.13

# 6. Setup Direktori
RUN mkdir -p /opt/genieacs /opt/genieacs/ext /var/log/genieacs && \
    chown -R genieacs:genieacs /opt/genieacs /var/log/genieacs

# 7. Copy file & entrypoint
# RUN rm -rf /usr/local/lib/node_modules/genieacs/public
COPY --chown=genieacs:genieacs genieacs/public /usr/local/lib/node_modules/genieacs/
COPY --chown=genieacs:genieacs genieacs/bin /usr/local/lib/node_modules/genieacs/
COPY --chown=genieacs:genieacs genieacs-backup/genieacs /usr/lib/node_modules/genieacs/db
COPY docker-entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
EXPOSE 3000 1547 1557 1567
