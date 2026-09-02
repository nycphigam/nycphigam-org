#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
POSTGRES_DIR="$PROJECT_ROOT/.postgres"
DATA_DIR="$POSTGRES_DIR/data"
LOG_FILE="$POSTGRES_DIR/postgres.log"
DATABASE_NAME="${DATABASE_NAME:-nycphigam}"
POSTGRES_PORT="${POSTGRES_PORT:-5432}"
POSTGRES_USER="${POSTGRES_USER:-$(id -un)}"

start() {
  require_commands initdb pg_ctl createdb psql
  mkdir -p "$POSTGRES_DIR"

  if [ ! -f "$DATA_DIR/PG_VERSION" ]; then
    initdb --auth-host=trust --auth-local=trust --username="$POSTGRES_USER" --pgdata="$DATA_DIR" >/dev/null
  fi

  if pg_ctl --pgdata="$DATA_DIR" status >/dev/null 2>&1; then
    verify_port
  else
    pg_ctl --pgdata="$DATA_DIR" --log="$LOG_FILE" --options="-p $POSTGRES_PORT" start >/dev/null
  fi

  if ! database_exists; then
    createdb --host=127.0.0.1 --port="$POSTGRES_PORT" --username="$POSTGRES_USER" "$DATABASE_NAME"
  fi

  echo "PostgreSQL is ready at localhost:$POSTGRES_PORT/$DATABASE_NAME"
}

stop() {
  if [ -f "$DATA_DIR/PG_VERSION" ] && pg_ctl --pgdata="$DATA_DIR" status >/dev/null 2>&1; then
    pg_ctl --pgdata="$DATA_DIR" stop --mode=fast
  fi
}

database_exists() {
  psql --host=127.0.0.1 --port="$POSTGRES_PORT" --username="$POSTGRES_USER" --dbname=postgres --tuples-only --no-align --command="SELECT 1 FROM pg_database WHERE datname = '$DATABASE_NAME'" | grep -qx '1'
}

verify_port() {
  local running_port
  running_port="$(sed -n '4p' "$DATA_DIR/postmaster.pid")"

  if [ "$running_port" != "$POSTGRES_PORT" ]; then
    echo "PostgreSQL is already running from $DATA_DIR on port $running_port. Stop it with '$0 stop' before changing POSTGRES_PORT." >&2
    exit 1
  fi
}

require_commands() {
  for command in "$@"; do
    if ! command -v "$command" >/dev/null 2>&1; then
      echo "$command is required to run PostgreSQL locally." >&2
      exit 1
    fi
  done
}

case "${1:-}" in
  start) start ;;
  stop) stop ;;
  *)
    echo "Usage: $0 {start|stop}" >&2
    exit 1
    ;;
esac
