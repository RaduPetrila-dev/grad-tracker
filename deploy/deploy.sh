#!/bin/sh
# Runs every 5 minutes from cron on the EC2 server.
# Pulls new config and the newest image. "up -d" restarts a container only when its image changed.
set -e
cd "$HOME/grad-tracker"
git pull --quiet
docker compose -f docker-compose.prod.yml pull --quiet
docker compose -f docker-compose.prod.yml up -d --remove-orphans
