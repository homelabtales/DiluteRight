#!/bin/bash

# Stoping the container
docker image prune --all --force

# Downloading and overwriting the compose file
mkdir -p /home/juronja/apps
wget -O /home/juronja/apps/compose.yaml https://raw.githubusercontent.com/juronja/DiluteRight/refs/heads/main/compose.yaml

# Starting the container
cd /home/juronja/apps || exit
docker compose up -d --remove-orphans