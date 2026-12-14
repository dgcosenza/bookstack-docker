#!/usr/bin/env bash
# End-to-end smoke test for dgcosenza/bookstack.
# Spins up companion dgcosenza/mariadb from GHCR, runs BookStack rootless
# (uid 33, --cap-drop ALL), verifies migrations, /status, and /login HTML.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/bookstack:latest}}"
NET="bookstack-smoke-net-$$"
DB_NAME="bookstack-smoke-db-$$"
APP_NAME="bookstack-smoke-app-$$"

cleanup() {
  docker rm -f "$APP_NAME" "$DB_NAME" >/dev/null 2>&1 || true
  docker network rm "$NET" >/dev/null 2>&1 || true
}
trap cleanup EXIT

EPHEMERAL_PW="bs-smoke-$(date +%s)-pw"
EPHEMERAL_KEY="base64:$(head -c 32 /dev/urandom | base64 -w0)"

docker network create "$NET" >/dev/null

echo "== 1. Start companion MariaDB (from GHCR)"
docker run -d --name "$DB_NAME" --network "$NET" \
  -e MARIADB_ROOT_PASSWORD="$EPHEMERAL_PW" \
  -e MARIADB_DATABASE=bookstack \
  -e MARIADB_USER=bookstack \
  -e MARIADB_PASSWORD="$EPHEMERAL_PW" \
  ghcr.io/dgcosenza/mariadb:latest >/dev/null

for _ in $(seq 1 45); do
  st="$(docker inspect -f '{{.State.Health.Status}}' "$DB_NAME" 2>/dev/null || echo starting)"
  [ "$st" = "healthy" ] && break
  sleep 2
done
test "$(docker inspect -f '{{.State.Health.Status}}' "$DB_NAME")" = "healthy"

echo "== 2. Start BookStack rootless (--cap-drop ALL, uid 33)"
docker run -d --name "$APP_NAME" --network "$NET" \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:uid=33,gid=33,mode=1777,size=64m \
  -e APP_URL="http://localhost:8080" \
  -e APP_KEY="$EPHEMERAL_KEY" \
  -e DB_HOST="$DB_NAME" \
  -e DB_PORT=3306 \
  -e DB_DATABASE=bookstack \
  -e DB_USERNAME=bookstack \
  -e DB_PASSWORD="$EPHEMERAL_PW" \
  "$IMAGE"

for _ in $(seq 1 60); do
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$APP_NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker logs "$APP_NAME"; exit 1; }
  sleep 2
done
if [ "$(docker inspect -f '{{.State.Health.Status}}' "$APP_NAME")" != "healthy" ]; then
  docker logs "$APP_NAME"
  exit 1
fi

test "$(docker exec "$APP_NAME" id -u)" = "33"
docker exec "$APP_NAME" curl -fsS -o /dev/null http://127.0.0.1:8080/status
LOGIN_HTML="$(docker exec "$APP_NAME" curl -fsS http://127.0.0.1:8080/login)"
grep -qi "BookStack" <<< "$LOGIN_HTML"
echo "Smoke test passed."
