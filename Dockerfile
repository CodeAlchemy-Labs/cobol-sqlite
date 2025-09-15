FROM debian:stable-slim

# Install GnuCOBOL + SQLite
RUN apt-get update && \
    apt-get install -y gnucobol sqlite3 libsqlite3-dev unixodbc unixodbc-dev && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app
