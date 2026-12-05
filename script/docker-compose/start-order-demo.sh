#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if [ -z "${DOCKER_HOST:-}" ] && ! docker info >/dev/null 2>&1; then
  socket="$HOME/.colima/${ORDER_DEMO_COLIMA_PROFILE:-yudao}/docker.sock"
  if [ -S "$socket" ]; then export DOCKER_HOST="unix://$socket"; fi
fi

if ! docker compose version >/dev/null 2>&1 || ! docker buildx version >/dev/null 2>&1; then
  if command -v brew >/dev/null 2>&1; then
    plugins="$(brew --prefix)/lib/docker/cli-plugins"
    if [[ -x "$plugins/docker-compose" && -x "$plugins/docker-buildx" ]]; then
      config_dir="$(mktemp -d)"
      trap 'rm -rf "$config_dir"' EXIT
      printf '{"cliPluginsExtraDirs":["%s"]}\\n' "$plugins" > "$config_dir/config.json"
      export DOCKER_CONFIG="$config_dir"
    fi
  fi
fi
docker compose version >/dev/null

if [[ ! -e .env.order-demo ]]; then
  (
    umask 077
    set -o noclobber
    printf 'MYSQL_ROOT_PASSWORD=%s\nMYSQL_PASSWORD=%s\nREDIS_PASSWORD=%s\n' \
      "$(openssl rand -hex 24)" "$(openssl rand -hex 24)" "$(openssl rand -hex 24)" > .env.order-demo
  )
fi

compose=(docker compose --env-file .env.order-demo -f docker-compose.yml -f docker-compose.order-demo.yml)
if [[ "${1:-}" == --no-build ]]; then
  "${compose[@]}" up -d --no-build
else
  "${compose[@]}" up -d --build
fi
admin=$("${compose[@]}" port web 80)
customer=$("${compose[@]}" port customer 80)
for ((attempt = 0; attempt < 45; attempt++)); do
  if curl --noproxy '*' --max-time 3 -fsS "http://$admin/admin-api/system/tenant/get-id-by-name?name=%E8%8A%8B%E9%81%93%E6%BA%90%E7%A0%81" 2>/dev/null \
     | grep -q '"code":0' && curl --noproxy '*' --max-time 3 -fsS "http://$customer/" -o /dev/null; then
    printf '\nM 端 http://%s/pay-demo/orders（admin / admin123，租户 芋道源码）\n' "$admin"
    printf 'C 端 http://%s/pages/order/index（13800000001 / admin123）\n' "$customer"
    exit 0
  fi
  sleep 2
done
"${compose[@]}" logs --tail=40 yudao-server
exit 1
