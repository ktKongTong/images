variable "REGISTRY" {
  default = "ghcr.io/ktkongtong"
}

variable "TAG_SUFFIX" {
  default = ""
}

variable "PG_MAJOR" {
  default = "17"
}

variable "PG_DEBIAN_CODENAME" {
  default = "bookworm"
}

variable "PG_EXTENSIONS" {
  default = "pgvector pgroonga"
}

variable "PG_ENABLE_SSL" {
  default = "true"
}

group "default" {
  targets = ["postgres"]
}

target "postgres" {
  context    = "."
  dockerfile = "Dockerfile"
  platforms  = ["linux/amd64", "linux/arm64"]
  args = {
    PG_MAJOR           = PG_MAJOR
    PG_DEBIAN_CODENAME = PG_DEBIAN_CODENAME
    PG_EXTENSIONS      = PG_EXTENSIONS
    PG_ENABLE_SSL      = PG_ENABLE_SSL
  }
  tags = TAG_SUFFIX != "" ? [
    "${REGISTRY}/postgres:${PG_MAJOR}-${PG_DEBIAN_CODENAME}",
    "${REGISTRY}/postgres:${PG_MAJOR}-${PG_DEBIAN_CODENAME}-${TAG_SUFFIX}"
  ] : [
    "${REGISTRY}/postgres:${PG_MAJOR}-${PG_DEBIAN_CODENAME}"
  ]
}
