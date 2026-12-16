#!/bin/sh
set -eu

if [ -z "${APP_KEY:-}" ]; then
    echo "APP_KEY must be configured for the demo service." >&2
    exit 1
fi

export APP_KEY="$(php -r '
$key = getenv("APP_KEY");
$decoded = str_starts_with($key, "base64:")
    ? base64_decode(substr($key, 7), true)
    : $key;

if ($decoded !== false && strlen($decoded) === 32) {
    echo $key;
    exit;
}

echo "base64:".base64_encode(hash("sha256", $key, true));
')"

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
