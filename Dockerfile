# Gunakan 22.04 untuk kompatibilitas MongoDB 7.0 yang lebih baik
FROM ubuntu:20.04

# Hindari interaksi saat install
ENV DEBIAN_FRONTEND=noninteractive

# 1. Install dependencies dasar
RUN apt-get update && apt-get install -y gnupg curl lsb-release sudo

# 2. Tambah user genieacs
RUN useradd --system --no-create-home --user-group genieacs || true

# 3. Instalasi Node.js 20.x
RUN apt-get update && apt-get install -y wget && \
    wget --quiet -O - https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs

# 4. Instalasi MongoDB 7.0 (Pastikan CPU Anda mendukung AVX)
RUN curl -fsSL https://pgp.mongodb.com/server-7.0.asc | gpg --dearmor -o /usr/share/keyrings/mongodb-server-7.0.gpg && \
    echo "deb [ arch=amd64,arm64 signed-by=/usr/share/keyrings/mongodb-server-7.0.gpg ] https://repo.mongodb.org/apt/ubuntu jammy/mongodb-org/7.0 multiverse" | tee /etc/apt/sources.list.d/mongodb-org-7.0.list && \
    apt-get update && \
    apt-get install -y mongodb-org

# 5. Instalasi GenieACS
RUN npm install -g genieacs@1.2.13

# 6. Siapkan direktori dan permissions
RUN mkdir -p /opt/genieacs /opt/genieacs/ext /var/log/genieacs /var/lib/mongodb && \
    chown -R genieacs:genieacs /opt/genieacs /var/log/genieacs /var/lib/mongodb

# 7. Salin file frontend dan backup (pastikan path lokal benar)
COPY --chown=genieacs:genieacs genieacs /var/frontend/
COPY --chown=genieacs:genieacs genieacs-backup/genieacs /usr/lib/node_modules/genieacs/db

COPY docker-entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

EXPOSE 3000 7547 7557 7567

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
