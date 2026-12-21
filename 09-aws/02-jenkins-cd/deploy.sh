#!/usr/bin/env bash
set -e

# runs on the EC2 instance
docker pull ${DOCKER_USER}/my-app:${IMAGE_TAG}
docker stop my-app || true
docker rm my-app || true
docker run -d --name my-app -p 3000:3000 ${DOCKER_USER}/my-app:${IMAGE_TAG}
