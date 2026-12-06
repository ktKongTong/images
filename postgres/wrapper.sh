#!/usr/bin/env bash
set -euo pipefail

SSL_DIR="/var/lib/postgresql/data/ssl"
EXTRA_ARGS=()

is_postgres_cmd=false
if [ "${#}" -eq 0 ] || [ "$1" = "postgres" ] || [ "${1#-}" != "$1" ]; then
  is_postgres_cmd=true
fi

if [ "$is_postgres_cmd" = true ] && [ "${PG_ENABLE_SSL:-true}" = "true" ]; then
  mkdir -p "$SSL_DIR"

  if [ ! -f "$SSL_DIR/server.crt" ] || [ ! -f "$SSL_DIR/server.key" ]; then
    openssl req -new -x509 -days 3650 -nodes \
      -subj "/CN=postgres" \
      -addext "subjectAltName=DNS:localhost,IP:127.0.0.1" \
      -keyout "$SSL_DIR/server.key" \
      -out "$SSL_DIR/server.crt"
  fi

  chown -R postgres:postgres "$SSL_DIR"
  chmod 600 "$SSL_DIR/server.key"
  chmod 644 "$SSL_DIR/server.crt"

  EXTRA_ARGS+=(
    -c ssl=on
    -c "ssl_cert_file=${SSL_DIR}/server.crt"
    -c "ssl_key_file=${SSL_DIR}/server.key"
  )
fi

exec /usr/local/bin/docker-entrypoint.sh "$@" "${EXTRA_ARGS[@]}"
