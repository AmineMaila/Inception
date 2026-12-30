FROM debian:bookworm

RUN apt-get update -y && apt-get install -y curl php8.2-fpm php8.2-mysql php8.2-cli

COPY ./tools/wordpress.sh /

RUN chmod +x wordpress.sh

ENTRYPOINT ["./wordpress.sh"]