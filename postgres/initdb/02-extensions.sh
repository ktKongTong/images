#!/usr/bin/env bash
set -euo pipefail

if [ -n "${PG_INIT_EXTENSIONS:-}" ]; then
  IFS=',' read -ra EXTS <<< "$PG_INIT_EXTENSIONS"
  for ext in "${EXTS[@]}"; do
    ext="$(echo "$ext" | xargs)"
    if [ -n "$ext" ]; then
      psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" \
        -c "CREATE EXTENSION IF NOT EXISTS \"${ext}\";"
    fi
  done
fi
