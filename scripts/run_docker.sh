#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

# Prefer buildx with --load (avoids cache-only images)
if command -v docker >/dev/null 2>&1; then
  docker buildx build --load -f docker/Dockerfile -t pret-a-depenser-api .
  docker run -p 8000:8000 pret-a-depenser-api
else
  echo "Docker is not installed or not in PATH."
  exit 1
fi
