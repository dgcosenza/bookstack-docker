#!/usr/bin/env bash
# Hardened rootless entrypoint for dgcosenza/bookstack.
set -Eeuo pipefail

file_env() {
  local var="$1"
  local fileVar="${var}_FILE"
  if [ -n "${!fileVar:-}" ] && [ -f "${!fileVar}" ]; then
    export "$var"="$(< "${!fileVar}")"
    unset "$fileVar"
  fi
}

file_env APP_KEY
file_env DB_PASSWORD

mkdir -p \
  /tmp/apache2/lock \
  /var/www/bookstack/storage/framework/cache/data \
  /var/www/bookstack/storage/framework/sessions \
  /var/www/bookstack/storage/framework/views \
  /var/www/bookstack/storage/logs \
  /var/www/bookstack/storage/uploads \
  /var/www/bookstack/public/uploads \
  /var/www/bookstack/bootstrap/cache

rm -f /tmp/apache2/apache2.pid

if [ -z "${APP_KEY:-}" ]; then
  echo "ERROR: APP_KEY (or APP_KEY_FILE) must be set (e.g. base64:<32-random-bytes>)." >&2
  exit 1
fi

if [ "${SKIP_MIGRATIONS:-false}" != "true" ] && [ -n "${DB_HOST:-}" ]; then
  echo "==> Running BookStack database migrations..."
  php /var/www/bookstack/artisan migrate --force
fi

exec "$@"
