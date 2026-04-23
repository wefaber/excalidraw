  GNU nano 7.2                                       deploy.sh                                                 
#!/usr/bin/env bash
# Runs from $GITHUB_WORKSPACE (actions/checkout workspace).
# Podman container build — no Bun involved; yarn runs inside Docker.
set -euo pipefail

LIVE=/var/www/excalidraw
FLAG=/run/nginx-maintenance/excalidraw

maintenance_on()  { mkdir -p /run/nginx-maintenance; touch "$FLAG"; sudo nginx -s reload; }
maintenance_off() { rm -f "$FLAG"; sudo nginx -s reload; }
trap maintenance_off EXIT

maintenance_on

rsync -a --delete --exclude='.git/' . "$LIVE/"

cd "$LIVE"
podman-compose -f docker-compose.prod.yml up --build -d --remove-orphans




