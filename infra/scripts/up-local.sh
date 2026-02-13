#!/usr/bin/env bash
# Start local Docker stack (Postgres, Redis, Mailpit)
set -e
cd "$(dirname "$0")/../.."
docker compose -f docker-compose.local.yml up -d
echo "Stack up. Postgres:5432 Redis:6379 Mailpit:1025/8025"
