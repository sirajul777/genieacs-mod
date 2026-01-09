# Gunakan image Ubuntu 22.04 (focal) sebagai base
FROM ubuntu:24.04

# Pastikan kontainer tetap berjalan di foreground
CMD tail -f /dev/null

# Setel variabel lingkungan default
# ENV GENIEACS_UI_JWT_SECRET=secret

# Layer Build Pertama: Tambahkan user dan direktori dasar
RUN useradd --system --no-create-home --user-group genieacs || true && \
    mkdir -p /opt/genieacs /opt/genieacs/ext /var/log/genieacs /var/frontend/genieacs /var/lib/mongodb && \
    chown -R genieacs:genieacs /opt/genieacs /var/log/genieacs /var/frontend/genieacs /var/lib/mongodb

# Layer Build Kedua: Instalasi semua software
RUN apt-get update && apt-get install -y gnupg curl lsb-release && \
    # Instalasi Node.js v20.x
    curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs && \
    node -v && \
    # Instalasi MongoDB repository (hanya untuk alat client seperti mongorestore)
    # Instalasi MongoDB Client Tools (menggunakan metode GPG Key modern untuk Ubuntu 22.04)
    # Change your MongoDB installation lines to:
    curl -fsSL pgp.mongodb.com | gpg --dearmor -o /usr/share/keyrings/mongodb-server-4.4.gpg && \
    echo "deb [ arch=amd64,arm64 signed-by=/usr/share/keyrings/mongodb-server-4.4.gpg ] repo.mongodb.org focal/mongodb-org/4.4 multiverse" | tee /etc/apt/sources.list.d/mongodb-org-4.4.list && \
    # curl -fsSL https://pgp.mongodb.com/server-7.0.asc | gpg --dearmor -o /usr/share/keyrings/mongodb-server-7.0.gpg && \
    # echo "deb [ arch=amd64,arm64 signed-by=/usr/share/keyrings/mongodb-server-7.0.gpg ] https://repo.mongodb.org/apt/ubuntu jammy/mongodb-org/7.0 multiverse" | tee /etc/apt/sources.list.d/mongodb-org-7.0.list && \
    apt-get update && \
    apt-get install -y mongodb-org && \
    # Instalasi GenieACS
    npm install -g genieacs@1.2.13 

# Layer Build Ketiga: Salin file modifikasi tampilan dan entrypoint
COPY --chown=genieacs:genieacs genieacs /var/frontend/
COPY --chown=genieacs:genieacs genieacs-backup/genieacs /usr/lib/node_modules/genieacs/db 



# Salin entrypoint script yang akan menjalankan layanan (dari jawaban sebelumnya)
COPY docker-entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-entrypoint.sh
ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]


# Dokumentasikan port yang digunakan
EXPOSE 3000 7547 7557 7567
