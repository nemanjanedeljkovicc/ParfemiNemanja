#!/bin/sh
set -eu

port="${PORT:-10000}"
if [ "$port" != "10000" ]; then
    sed -i "s/10000/${port}/g" /etc/apache2/ports.conf /etc/apache2/sites-available/000-default.conf
fi

if [ -n "${RENDER_EXTERNAL_URL:-}" ]; then
    export APP_URL="$RENDER_EXTERNAL_URL"
fi

database="${DB_DATABASE:-/var/www/html/database/database.sqlite}"
new_database=false
if [ ! -f "$database" ]; then
    mkdir -p "$(dirname "$database")"
    touch "$database"
    new_database=true
fi

chown www-data:www-data "$database"
php artisan migrate --force

if [ "$new_database" = true ]; then
    php artisan db:seed --class=ShowcaseSeeder --force
fi

exec apache2-foreground
