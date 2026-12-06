#!/usr/bin/env bash
set -euo pipefail

if [ "${PG_ENABLE_SSL:-true}" = "true" ]; then
  sed -i 's/^host[[:space:]]\+all[[:space:]]\+all[[:space:]]\+all/hostssl all all all/' "$PGDATA/pg_hba.conf"
fi
