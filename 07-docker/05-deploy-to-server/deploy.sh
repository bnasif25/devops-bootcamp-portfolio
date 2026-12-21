#!/usr/bin/env sh
# run on the server, after logging in to the private registry
set -e

docker compose -f docker-compose.yaml pull my-app
docker compose -f docker-compose.yaml up -d
docker compose -f docker-compose.yaml ps
