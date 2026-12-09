#!/usr/bin/env bash

# PostgreSQL for this course, in Apple's `container` runtime (not Docker).
# Separate from every other course: own container, volume, and port.
#
# Usage: tools/pg.sh <command>
#   up          start (creating if needed); creates the app and test databases
#   down        stop the container; data is kept
#   status      show whether the container is running
#   psql [db]   open psql (default: app db), or run SQL from stdin:
#               tools/pg.sh psql < migrations/001_init.sql
#   url [test]  print the connection string (add "test" for the test database)
#   env         print DATABASE_URL / TEST_DATABASE_URL exports: eval "$(tools/pg.sh env)"
#   reset-test  drop and recreate the test database (clean slate for tests)
#   logs        show container logs
#   destroy     remove the container and its data volume

set -euo pipefail

container_name="sm-postgres"
volume_name="sm-postgres-data"
image="postgres:18-alpine"

postgres_user="${POSTGRES_USER:-course}"
postgres_password="${POSTGRES_PASSWORD:-course}"
app_db="${POSTGRES_DB:-notes}"
test_db="${app_db}_test"
postgres_port="${SM_POSTGRES_PORT:-5437}"

require_container_service() {
  if ! command -v container >/dev/null 2>&1; then
    echo "Apple container is not installed. See https://github.com/apple/container." >&2
    exit 1
  fi
  if ! container system status >/dev/null 2>&1; then
    echo "The container service is not running. Start it with: container system start" >&2
    exit 1
  fi
}

container_exists() { container inspect "${container_name}" >/dev/null 2>&1; }
container_running() { grep -qx "${container_name}" <<<"$(container list --quiet)"; }

postgres_ready() {
  container exec "${container_name}" pg_isready -U "${postgres_user}" -d "${app_db}" >/dev/null 2>&1
}

# Postgres can be ready inside the VM before the published port forwards
# connections, so also send an SSLRequest from the Mac and expect a reply.
postgres_reachable_from_host() {
  local reply
  reply="$( (printf '\x00\x00\x00\x08\x04\xd2\x16\x2f'; sleep 1) | nc -w 2 127.0.0.1 "${postgres_port}" 2>/dev/null | head -c 1 || true)"
  [[ "${reply}" == "N" || "${reply}" == "S" ]]
}

wait_for_postgres() {
  echo "Waiting for PostgreSQL to become ready..."
  for _ in $(seq 1 60); do
    if postgres_ready && postgres_reachable_from_host; then
      echo "PostgreSQL is ready on localhost:${postgres_port}."
      return 0
    fi
    sleep 1
  done
  echo "PostgreSQL did not become ready in time." >&2
  container logs "${container_name}" >&2 || true
  exit 1
}

psql_in_container() {
  local db="$1"
  shift
  container exec -i "${container_name}" psql -U "${postgres_user}" -d "${db}" "$@"
}

ensure_test_db() {
  local exists
  exists="$(psql_in_container "${app_db}" -tAc "select 1 from pg_database where datname = '${test_db}'")"
  if [[ "${exists}" != "1" ]]; then
    psql_in_container "${app_db}" -q -c "create database ${test_db}"
    echo "Created test database ${test_db}."
  fi
}

start_postgres() {
  if container_running; then
    echo "PostgreSQL is already running."
  elif container_exists; then
    container start "${container_name}" >/dev/null
  else
    if ! container volume inspect "${volume_name}" >/dev/null 2>&1; then
      container volume create "${volume_name}" >/dev/null
    fi
    container run --detach \
      --name "${container_name}" \
      --env POSTGRES_DB="${app_db}" \
      --env POSTGRES_USER="${postgres_user}" \
      --env POSTGRES_PASSWORD="${postgres_password}" \
      --publish "127.0.0.1:${postgres_port}:5432" \
      --volume "${volume_name}:/var/lib/postgresql" \
      "${image}" >/dev/null
  fi
  wait_for_postgres
  ensure_test_db
}

stop_postgres() {
  if container_running; then
    container stop "${container_name}" >/dev/null
    echo "PostgreSQL stopped."
  else
    echo "PostgreSQL is not running."
  fi
}

destroy_postgres() {
  stop_postgres
  if container_exists; then
    container delete "${container_name}" >/dev/null
  fi
  if container volume inspect "${volume_name}" >/dev/null 2>&1; then
    container volume delete "${volume_name}" >/dev/null
  fi
  echo "PostgreSQL container and data volume removed."
}

require_running() {
  if ! container_running; then
    echo "PostgreSQL is not running. Start it with: tools/pg.sh up" >&2
    exit 1
  fi
}

url_for() {
  echo "postgresql://${postgres_user}:${postgres_password}@localhost:${postgres_port}/$1"
}

require_container_service

case "${1:-}" in
  up) start_postgres ;;
  down) stop_postgres ;;
  status)
    if container_running; then echo "running on localhost:${postgres_port}"; else echo "stopped"; fi
    ;;
  psql)
    require_running
    db="${2:-${app_db}}"
    if [[ -t 0 ]]; then
      container exec -it "${container_name}" psql -U "${postgres_user}" -d "${db}"
    else
      psql_in_container "${db}" -v ON_ERROR_STOP=1
    fi
    ;;
  url)
    if [[ "${2:-}" == "test" ]]; then url_for "${test_db}"; else url_for "${app_db}"; fi
    ;;
  env)
    echo "export DATABASE_URL=$(url_for "${app_db}")"
    echo "export TEST_DATABASE_URL=$(url_for "${test_db}")"
    ;;
  reset-test)
    require_running
    psql_in_container "${app_db}" -q -c "drop database if exists ${test_db} with (force)"
    ensure_test_db
    ;;
  logs) container logs "${container_name}" ;;
  destroy) destroy_postgres ;;
  *)
    echo "Usage: $0 up|down|status|psql [db]|url [test]|env|reset-test|logs|destroy" >&2
    exit 1
    ;;
esac
