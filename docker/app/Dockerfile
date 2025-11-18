FROM php:8.2-fpm-alpine

RUN apk add --no-cache bash git curl libpng-dev libjpeg-turbo-dev libwebp-dev libxpm-dev libxml2-dev oniguruma-dev zip unzip icu-dev zlib-dev libzip-dev \
    && docker-php-ext-configure gd --with-jpeg --with-webp --with-xpm \
    && docker-php-ext-install pdo pdo_mysql mbstring exif pcntl bcmath gd sockets zip xml

# install composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html

# create www-data user
RUN addgroup -g 1000 www && adduser -D -G www -u 1000 www

# copy entrypoint script placeholder
COPY ./docker/app/start.sh /usr/local/bin/start.sh
RUN chmod +x /usr/local/bin/start.sh

CMD ["/usr/local/bin/start.sh"]