FROM debian:bookworm

RUN apt-get update -y && apt-get install -y curl mariadb-client php8.2-fpm php8.2-mysql php8.2-cli php8.2-zip

COPY ./tools/wordpress.sh /

RUN chmod +x wordpress.sh

ENTRYPOINT ["./wordpress.sh"]