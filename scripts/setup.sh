#!/bin/sh
set -e
cp .env.example .env
docker compose up -d --build
sleep 5
# run composer and artisan inside container
docker compose exec app composer install --no-interaction --prefer-dist
docker compose exec app php artisan key:generate
docker compose exec app php artisan migrate --seed
