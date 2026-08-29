#!/bin/sh
set -u

release_tag="${1:?release tag is required}"
caddy_container="${2:?Caddy container name is required}"
release_dir="/srv/apps/portfolio/releases/$release_tag"
app_dir="/srv/apps/portfolio/current"
caddy_dir="/srv/caddy/sites"
caddy_file="$caddy_dir/portfolio.caddy"
previous_tag=""
had_caddy_file="false"

mkdir -p "$app_dir" "$caddy_dir"
if [ -f "$app_dir/.env" ]; then
  previous_tag="$(sed -n 's/^IMAGE_TAG=//p' "$app_dir/.env" | head -n 1)"
fi

rollback() {
  if [ "$had_caddy_file" = true ] && [ -f "$caddy_file.previous" ]; then
    mv "$caddy_file.previous" "$caddy_file"
  else
    rm -f "$caddy_file"
  fi
  if [ -n "$previous_tag" ]; then
    printf 'IMAGE_TAG=%s\n' "$previous_tag" > "$app_dir/.env"
    (cd "$app_dir" && docker compose up -d --no-build)
  elif [ -f "$app_dir/compose.yaml" ]; then
    (cd "$app_dir" && docker compose down)
  fi
}
trap 'rollback; exit 1' INT TERM HUP

deploy() {
  cp "$release_dir/compose.yaml" "$app_dir/compose.yaml" || return 1
  gzip -dc "$release_dir/portfolio-image.tar.gz" | docker load || return 1
  if [ -f "$caddy_file" ]; then
    had_caddy_file="true"
    cp "$caddy_file" "$caddy_file.previous" || return 1
  fi
  cp "$release_dir/portfolio.caddy" "$caddy_file" || return 1
  docker exec "$caddy_container" caddy validate --config /etc/caddy/Caddyfile || return 1
  printf 'IMAGE_TAG=%s\n' "$release_tag" > "$app_dir/.env" || return 1
  (cd "$app_dir" && docker compose up -d --no-build --remove-orphans) || return 1

  container_id="$(cd "$app_dir" && docker compose ps -q portfolio)" || return 1
  attempt=0
  health="starting"
  while [ "$attempt" -lt 30 ]; do
    health="$(docker inspect --format '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$container_id")" || return 1
    [ "$health" = healthy ] && break
    [ "$health" = unhealthy ] && return 1
    attempt=$((attempt + 1))
    sleep 2
  done
  [ "$health" = healthy ] || return 1
  docker exec "$caddy_container" caddy reload --config /etc/caddy/Caddyfile || return 1
  rm -f "$caddy_file.previous"
}

if ! deploy; then
  rollback
  exit 1
fi

trap - INT TERM HUP
