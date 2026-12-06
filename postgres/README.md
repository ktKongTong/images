# postgres

PostgreSQL (`bookworm`) with Pigsty (`pig`) extension packages and built-in self-signed SSL.

- **Image**: `ghcr.io/ktkongtong/postgres:17-bookworm`
- **Architectures**: `linux/amd64`, `linux/arm64`
- **Default extensions**: `pgvector`, `pgroonga`
- **Default SSL**: enabled (`hostssl` enforced for external TCP; cert persisted under `/var/lib/postgresql/data/ssl`)

## Build Args (`Dockerfile` / `docker-bake.hcl`)

| Arg | Default | Description |
| :--- | :--- | :--- |
| `PG_MAJOR` | `17` | PostgreSQL major version |
| `PG_DEBIAN_CODENAME` | `bookworm` | Debian base codename (keep fixed when reusing volumes) |
| `PG_EXTENSIONS` | `pgvector pgroonga` | Space-separated [Pigsty](https://pigsty.io/ext) extension packages |
| `PG_ENABLE_SSL` | `true` | Enable self-signed SSL and enforce `hostssl` |

## Local Build (Docker Bake)

```bash
cd postgres

# Build with defaults
docker buildx bake --load

# Override extensions
PG_EXTENSIONS="pgvector pgroonga pg_trgm" docker buildx bake --load
```

## Deploy (Zeabur / Docker)

Mount persistent volume at `/var/lib/postgresql/data` (data lives in `pgdata/`, SSL cert in `ssl/`):

```bash
docker run -d \
  -e POSTGRES_USER=postgres \
  -e POSTGRES_PASSWORD=your-password \
  -e POSTGRES_DB=app \
  -e PG_INIT_EXTENSIONS=vector,pgroonga \
  -v pg_data:/var/lib/postgresql/data \
  -p 5432:5432 \
  ghcr.io/ktkongtong/postgres:17-bookworm
```

Connect with `?sslmode=require` (or `?sslmode=no-verify` if your client rejects self-signed certs under `require`).
