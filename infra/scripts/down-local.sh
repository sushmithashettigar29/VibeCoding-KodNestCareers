#!/usr/bin/env bash
# Stop local Docker stack
set -e
cd "$(dirname "$0")/../.."
docker compose -f docker-compose.local.yml down
echo "Stack down."
