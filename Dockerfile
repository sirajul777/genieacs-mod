# Gunakan image Ubuntu 22.04 (focal) sebagai base
FROM ubuntu:22.04

# Pastikan kontainer tetap berjalan di foreground
CMD tail -f /dev/null

# Setel variabel lingkungan default
# ENV GENIEACS_UI_JWT_SECRET=secret

# Layer Build Pertama: Tambahkan user dan direktori dasar
RUN useradd --system --no-create-home --user-group genieacs || true && \
    mkdir -p /opt/genieacs /opt/genieacs/ext /var/log/genieacs /var/frontend/genieacs && \
    chown -R genieacs:genieacs /opt/genieacs /var/log/genieacs /var/frontend/genieacs

# Layer Build Kedua: Instalasi semua software
RUN apt-get update && apt-get install -y gnupg curl lsb-release && \
    # Instalasi Node.js v20.x
    curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs && \
    node -v && \
    # Instalasi MongoDB repository (hanya untuk alat client seperti mongorestore)
    # Instalasi MongoDB Client Tools (menggunakan metode GPG Key modern untuk Ubuntu 22.04)
    curl -fsSL https://pgp.mongodb.com/server-7.0.asc | gpg --dearmor -o /usr/share/keyrings/mongodb-server-7.0.gpg && \
    echo "deb [ arch=amd64,arm64 signed-by=/usr/share/keyrings/mongodb-server-7.0.gpg ] https://repo.mongodb.org/apt/ubuntu jammy/mongodb-org/7.0 multiverse" | tee /etc/apt/sources.list.d/mongodb-org-7.0.list && \
    # apt-get update && \
    # apt-get install -y mongodb-org-tools mongodb-org-shell && \
    apt-get update && \
    apt-get install -y mongodb-org && \
    # Instalasi GenieACS
    npm install -g genieacs@1.2.13 
    # ln -sf /usr/local/bin/ /usr/bin/ && \
    # chmod +x /usr/local/bin/* && \
    # # Bersihkan cache apt untuk memperkecil image
    # rm -rf /var/lib/apt/lists/*

# Layer Build Ketiga: Salin file modifikasi tampilan dan entrypoint
# PERINTAH BARU: Menyalin folder 'genieacs' lokal ke dalam lokasi modul UI GenieACS
# RUN rm -rf /usr/lib/node_modules/genieacs
# COPY --chown=genieacs:genieacs genieacs/public /usr/lib/node_modules/genieacs/public
# COPY --chown=genieacs:genieacs genieacs/bin/genieacs-ext /usr/lib/node_modules/genieacs/bin/genieacs-ext
# COPY --chown=genieacs:genieacs genieacs/bin/genieacs-cwmp /usr/lib/node_modules/genieacs/bin/genieacs-cwmp
# COPY --chown=genieacs:genieacs genieacs/bin/genieacs-fs /usr/lib/node_modules/genieacs/bin/genieacs-fs
# COPY --chown=genieacs:genieacs genieacs/bin/genieacs-nbi /usr/lib/node_modules/genieacs/bin/genieacs-nbi
# COPY --chown=genieacs:genieacs genieacs/bin/genieacs-ui /usr/lib/node_modules/genieacs/bin/genieacs-ui
COPY --chown=genieacs:genieacs genieacs /var/frontend/
COPY --chown=genieacs:genieacs genieacs-backup/genieacs /usr/lib/node_modules/genieacs/db 



# Salin entrypoint script yang akan menjalankan layanan (dari jawaban sebelumnya)
COPY docker-entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-entrypoint.sh
ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]


# Dokumentasikan port yang digunakan
EXPOSE 3000 7547 7557 7567
