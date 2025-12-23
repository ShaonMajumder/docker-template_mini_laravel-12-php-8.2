#!/usr/bin/env sh
set -e

if [ ! -f /var/www/html/.env ] && [ -f /var/www/html/.env.example ]; then
  cp /var/www/html/.env.example /var/www/html/.env
fi

if [ ! -d /var/www/html/vendor ]; then
  composer install --no-interaction --prefer-dist
fi

if [ -f /var/www/html/artisan ]; then
  php artisan key:generate --force
fi

php -S 0.0.0.0:8080 -t /var/www/html/public
