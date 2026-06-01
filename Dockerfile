FROM nextcloud:apache

LABEL maintainer="Seu Nome <seu-email@dominio.com>"

COPY --chown=www-data:www-data server/ /var/www/html/
