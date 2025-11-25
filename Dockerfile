FROM debian:bullseye-slim

RUN apt-get update && \
    apt-get install -y wget gnupg lsb-release nginx && \
    wget -qO - https://www.postgresql.org/media/keys/ACCC4CF8.asc | apt-key add - && \
    echo "deb http://apt.postgresql.org/pub/repos/apt $(lsb_release -cs)-pgdg main" > /etc/apt/sources.list.d/pgdg.list && \
    apt-get update && \
    apt-get install -y postgresql-17 && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /var/www/html
RUN echo "<h1>Hello Docker Nginx + PostgreSQL 17!</h1>" > index.html

EXPOSE 80 5432

CMD service postgresql start && nginx -g 'daemon off;'
