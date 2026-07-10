#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SERVICES=(aicore adscenter recommendations siterank)

for service in "${SERVICES[@]}"; do
  echo "Validating services/${service}"
  (
    cd "$ROOT_DIR/services/$service"
    go test ./...
  )
done
