#!/usr/bin/env bash

# PostgreSQL for this course, in Docker.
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
if [[ -z "${PG_HOST:-}" ]]; then
  case "$(hostname -s 2>/dev/null || uname -n)" in
    djmbp-fedora|djmbp-omarchy|omarchy-mac) postgres_host="omarchy76" ;;
    *) postgres_host="localhost" ;;
  esac
else
  postgres_host="${PG_HOST}"
fi
postgres_port="${SM_POSTGRES_PORT:-5437}"
repo_name="$(basename -- "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)")"

is_remote_host() {
  [[ "${postgres_host}" != "localhost" && "${postgres_host}" != "127.0.0.1" ]]
}

remote_pg() {
  local cmd="\$HOME/Workspace/labs/${repo_name}/tools/pg.sh"
  local arg
  for arg in "$@"; do
    cmd+=" $(printf '%q' "${arg}")"
  done
  # cmd is intentionally assembled locally with escaped args
  # shellcheck disable=SC2029
  ssh "${PG_SSH_HOST:-${postgres_host}}" "${cmd}"
}

remote_pg_tty() {
  local cmd="\$HOME/Workspace/labs/${repo_name}/tools/pg.sh"
  local arg
  for arg in "$@"; do
    cmd+=" $(printf '%q' "${arg}")"
  done
  # cmd is intentionally assembled locally with escaped args
  # shellcheck disable=SC2029
  ssh -t "${PG_SSH_HOST:-${postgres_host}}" "${cmd}"
}

require_container_service() {
  if ! command -v docker >/dev/null 2>&1; then
    echo "Docker is not installed. See https://docs.docker.com/engine/install/." >&2
    exit 1
  fi
  if ! docker info >/dev/null 2>&1; then
    echo "The Docker daemon is not running. Start it with: sudo systemctl start docker" >&2
    exit 1
  fi
}

container_exists() { docker container inspect "${container_name}" >/dev/null 2>&1; }
container_running() { grep -qx "${container_name}" <<<"$(docker ps --format '{{.Names}}')"; }

postgres_ready() {
  docker exec "${container_name}" pg_isready -h 127.0.0.1 -U "${postgres_user}" -d "${app_db}" >/dev/null 2>&1
}

# Verify the published port accepts connections from the host before returning.
postgres_reachable_from_host() {
  if command -v nc >/dev/null 2>&1; then
    local reply
    reply="$( (printf '\x00\x00\x00\x08\x04\xd2\x16\x2f'; sleep 1) | nc -w 2 "${postgres_host}" "${postgres_port}" 2>/dev/null | head -c 1 || true)"
    [[ "${reply}" == "N" || "${reply}" == "S" ]]
  else
    (exec 3<>"/dev/tcp/${postgres_host}/${postgres_port}") >/dev/null 2>&1
  fi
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
  docker logs "${container_name}" >&2 || true
  exit 1
}

psql_in_container() {
  local db="$1"
  shift
  docker exec -i "${container_name}" psql -U "${postgres_user}" -d "${db}" "$@"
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
    docker start "${container_name}" >/dev/null
  else
    if ! docker volume inspect "${volume_name}" >/dev/null 2>&1; then
      docker volume create "${volume_name}" >/dev/null
    fi
    local -a publish_args=(--publish "127.0.0.1:${postgres_port}:5432")
    if [[ -n "${PG_BIND_HOST:-}" ]]; then
      if [[ "${PG_BIND_HOST}" != "127.0.0.1" ]]; then
        publish_args+=(--publish "${PG_BIND_HOST}:${postgres_port}:5432")
      fi
    elif command -v tailscale >/dev/null 2>&1; then
      local ts_ip
      ts_ip="$(tailscale ip -4 2>/dev/null | head -n 1 || true)"
      if [[ -n "${ts_ip}" ]]; then
        publish_args+=(--publish "${ts_ip}:${postgres_port}:5432")
      fi
    fi
    docker run --detach \
      --restart unless-stopped \
      --name "${container_name}" \
      --env POSTGRES_DB="${app_db}" \
      --env POSTGRES_USER="${postgres_user}" \
      --env POSTGRES_PASSWORD="${postgres_password}" \
      "${publish_args[@]}" \
      --volume "${volume_name}:/var/lib/postgresql" \
      "${image}" >/dev/null
  fi
  wait_for_postgres
  ensure_test_db
}

stop_postgres() {
  if container_running; then
    docker stop "${container_name}" >/dev/null
    echo "PostgreSQL stopped."
  else
    echo "PostgreSQL is not running."
  fi
}

destroy_postgres() {
  stop_postgres
  if container_exists; then
    docker rm "${container_name}" >/dev/null
  fi
  if docker volume inspect "${volume_name}" >/dev/null 2>&1; then
    docker volume rm "${volume_name}" >/dev/null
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
  echo "postgresql://${postgres_user}:${postgres_password}@${postgres_host}:${postgres_port}/$1"
}

case "${1:-}" in
  up)
    if is_remote_host; then remote_pg "$@"; else require_container_service; start_postgres; fi
    ;;
  down)
    if is_remote_host; then remote_pg "$@"; else require_container_service; stop_postgres; fi
    ;;
  status)
    if is_remote_host; then
      if postgres_reachable_from_host; then
        echo "running on ${postgres_host}:${postgres_port}"
      else
        echo "stopped/unreachable (${postgres_host}:${postgres_port})"
      fi
    else
      require_container_service
      if container_running; then echo "running on localhost:${postgres_port}"; else echo "stopped"; fi
    fi
    ;;
  psql)
    db="${2:-${app_db}}"
    if is_remote_host; then
      if command -v psql >/dev/null 2>&1; then
        if [[ -t 0 ]]; then
          psql "$(url_for "${db}")"
        else
          psql "$(url_for "${db}")" -v ON_ERROR_STOP=1
        fi
      elif [[ -t 0 ]]; then
        remote_pg_tty "$@"
      else
        remote_pg "$@"
      fi
    else
      require_container_service
      require_running
      if [[ -t 0 ]]; then
        docker exec -it "${container_name}" psql -U "${postgres_user}" -d "${db}"
      else
        psql_in_container "${db}" -v ON_ERROR_STOP=1
      fi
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
    if is_remote_host; then
      remote_pg "$@"
    else
      require_container_service
      require_running
      psql_in_container "${app_db}" -q -c "drop database if exists ${test_db} with (force)"
      ensure_test_db
    fi
    ;;
  logs)
    if is_remote_host; then remote_pg "$@"; else require_container_service; docker logs "${container_name}"; fi
    ;;
  destroy)
    if is_remote_host; then remote_pg "$@"; else require_container_service; destroy_postgres; fi
    ;;
  *)
    echo "Usage: $0 up|down|status|psql [db]|url [test]|env|reset-test|logs|destroy" >&2
    exit 1
    ;;
esac
