ARG PG_MAJOR=17
ARG PG_DEBIAN_CODENAME=bookworm

FROM postgres:${PG_MAJOR}-${PG_DEBIAN_CODENAME}

ARG PG_MAJOR=17
ARG PG_EXTENSIONS="pgvector pgroonga"
ARG PG_ENABLE_SSL="true"

ENV PG_ENABLE_SSL=${PG_ENABLE_SSL} \
    PGDATA=/var/lib/postgresql/data/pgdata

RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends curl ca-certificates gnupg lsb-release openssl; \
    if [ -n "${PG_EXTENSIONS}" ]; then \
      curl -fsSL https://repo.pigsty.io/pig | bash; \
      pig repo add pigsty -u; \
      pig ext add -v "${PG_MAJOR}" -y ${PG_EXTENSIONS}; \
    fi; \
    rm -rf /var/lib/apt/lists/*

COPY wrapper.sh /usr/local/bin/wrapper.sh
COPY initdb/ /docker-entrypoint-initdb.d/
RUN chmod +x /usr/local/bin/wrapper.sh /docker-entrypoint-initdb.d/*.sh

VOLUME ["/var/lib/postgresql/data"]
EXPOSE 5432

ENTRYPOINT ["/usr/local/bin/wrapper.sh"]
CMD ["postgres"]
