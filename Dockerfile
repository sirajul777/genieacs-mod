# Gunakan 20.04 untuk menghindari error 'getaddrinfo thread failed'
FROM ubuntu:20.04

# Hindari prompt interaktif
ENV DEBIAN_FRONTEND=noninteractive

# 1. Install alat dasar (tambahkan wget)
RUN apt-get update && apt-get install -y gnupg wget lsb-release sudo

# 2. Tambah user genieacs
RUN useradd --system --no-create-home --user-group genieacs || true

# 3. Instalasi Node.js 20.x menggunakan wget (lebih stabil dari curl di sistem lama)
# 3. Instalasi Node.js 20.x (Metode Resmi 2026)
RUN apt-get update && apt-get install -y ca-certificates curl gnupg && \
    mkdir -p /etc/apt/keyrings && \
    curl -fsSL deb.nodesource.com | gpg --dearmor -o /etc/apt/keyrings/nodesource.gpg && \
    echo "deb [signed-by=/etc/apt/keyrings/nodesource.gpg] deb.nodesource.com nodistro main" | tee /etc/apt/sources.list.d/nodesource.list && \
    apt-get update && \
    apt-get install -y nodejs


# 4. Instalasi MongoDB 7.0 (Simpan file GPG dulu baru dearmor)
RUN wget -qO - https://pgp.mongodb.com/server-7.0.asc > /tmp/mongodb.asc && \
    cat /tmp/mongodb.asc | gpg --dearmor -o /usr/share/keyrings/mongodb-server-7.0.gpg && \
    echo "deb [ arch=amd64,arm64 signed-by=/usr/share/keyrings/mongodb-server-7.0.gpg ] https://repo.mongodb.org/apt/ubuntu focal/mongodb-org/7.0 multiverse" | tee /etc/apt/sources.list.d/mongodb-org-7.0.list && \
    apt-get update && \
    apt-get install -y mongodb-org

# 5. Instalasi GenieACS
RUN npm install -g genieacs@1.2.13

# 6. Setup Direktori
RUN mkdir -p /opt/genieacs /opt/genieacs/ext /var/log/genieacs /var/lib/mongodb && \
    chown -R genieacs:genieacs /opt/genieacs /var/log/genieacs /var/lib/mongodb

# 7. Copy file & entrypoint (Pastikan path lokal benar)
COPY --chown=genieacs:genieacs genieacs /var/frontend/
COPY --chown=genieacs:genieacs genieacs-backup/genieacs /usr/lib/node_modules/genieacs/db
COPY docker-entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

EXPOSE 3000 7547 7557 7567
ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
