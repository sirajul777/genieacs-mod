# Gunakan 20.04 untuk menghindari error 'getaddrinfo thread failed'
FROM ubuntu:20.04

# Hindari prompt interaktif
ENV DEBIAN_FRONTEND=noninteractive

# 1. Install alat dasar (tambahkan wget)
RUN apt-get update && apt-get install -y gnupg wget lsb-release sudo

# 2. Tambah user genieacs
RUN useradd --system --no-create-home --user-group genieacs || true

# 3. Instalasi Node.js 20.x menggunakan wget (lebih stabil dari curl di sistem lama)
# 3. Instalasi Node.js v20.19.6 Manual
RUN apt-get update && apt-get install -y xz-utils wget && \
    # Menggunakan tanda kutip ganda agar URL tidak dipotong shell
    wget --no-check-certificate -O /tmp/node.tar.xz "https://nodejs.org/dist/v20.19.6/node-v20.19.6-linux-x64.tar.xz" && \
    # Pastikan file yang terunduh adalah biner (minimal 20MB), bukan HTML
    [ $(stat -c%s /tmp/node.tar.xz) -gt 20000000 ] || (echo "File korup atau terpotong!" && exit 1) && \
    tar -xJf /tmp/node.tar.xz -C /usr/local --strip-components=1 && \
    rm /tmp/node.tar.xz && \
    node -v && npm -v

# 4. Instalasi MongoDB 4.4 (Metode Direct Key untuk menghindari GPG Agent error)
# RUN apt-get update && apt-get install -y gnupg wget && \
#     # 1. Unduh kunci dari URL Anda
#     wget --no-check-certificate -O /tmp/mongo.asc https://www.mongodb.org/static/pgp/server-4.4.asc && \
#     # 2. Konversi kunci ke format biner gpg dan simpan langsung ke folder trusted
#     gpg --dearmor < /tmp/mongo.asc > /etc/apt/trusted.gpg.d/mongodb-4.4.gpg && \
#     # 3. Buat source list sesuai URL Anda
#     echo "deb [ arch=amd64,arm64 ] https://repo.mongodb.org/apt/ubuntu focal/mongodb-org/4.4 multiverse" | tee /etc/apt/sources.list.d/mongodb-org-4.4.list && \
#     # 4. Update dan install
#     apt-get update && \
#     apt-get install -y mongodb-org && \
#     # systemctl start mongod.service && \ 
#     # systemctl start mongod && \
#     # Bersihkan file sementara
#     rm /tmp/mongo.asc








# # 4. Instalasi MongoDB 7.0 (Simpan file GPG dulu baru dearmor)
# RUN wget -qO - https://pgp.mongodb.com/server-7.0.asc > /tmp/mongodb.asc && \
#     cat /tmp/mongodb.asc | gpg --dearmor -o /usr/share/keyrings/mongodb-server-7.0.gpg && \
#     echo "deb [ arch=amd64,arm64 signed-by=/usr/share/keyrings/mongodb-server-7.0.gpg ] https://repo.mongodb.org/apt/ubuntu focal/mongodb-org/7.0 multiverse" | tee /etc/apt/sources.list.d/mongodb-org-7.0.list && \
#     apt-get update && \
#     apt-get install -y mongodb-org

# 5. Instalasi GenieACS
RUN npm install -g genieacs@1.2.13

# 6. Setup Direktori
RUN mkdir -p /opt/genieacs /opt/genieacs/ext /var/log/genieacs /var/lib/mongodb && \
    chown -R genieacs:genieacs /opt/genieacs /var/log/genieacs /var/lib/mongodb

# 7. Copy file & entrypoint (Pastikan path lokal benar)
COPY --chown=genieacs:genieacs genieacs /usr/local/lib/node_modules/genieacs
COPY --chown=genieacs:genieacs genieacs-backup/genieacs /usr/lib/node_modules/genieacs/db
COPY docker-entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
EXPOSE 3000 7547 7557 7567
