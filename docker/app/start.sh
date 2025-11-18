#!/bin/sh
# entrypoint: install vendor if missing and run php-fpm
if [ ! -d "/var/www/html/vendor" ]; then
  composer install --no-interaction --prefer-dist --optimize-autoloader
fi
php-fpm