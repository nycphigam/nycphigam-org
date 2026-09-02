#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VENV_DIR="$PROJECT_ROOT/.venv"
REQUIREMENTS_FILE="$(mktemp)"
cd "$PROJECT_ROOT"
PYTHON="${PYTHON:-python3.11}"

cleanup() {
  rm -f "$REQUIREMENTS_FILE"
}

trap cleanup EXIT

if ! command -v "$PYTHON" >/dev/null 2>&1; then
  echo "Python 3.11 is required. Install it, then rerun with PYTHON=/path/to/python3.11." >&2
  exit 1
fi

if ! "$PYTHON" -c 'import sys; raise SystemExit(sys.version_info[:2] != (3, 11))'; then
  echo "Python 3.11 is required; found $($PYTHON --version)." >&2
  exit 1
fi

if [ ! -x "$VENV_DIR/bin/python" ]; then
  "$PYTHON" -m venv "$VENV_DIR"
fi

"$VENV_DIR/bin/python" -m pip install --upgrade pip
"$VENV_DIR/bin/python" - <<'PY' > "$REQUIREMENTS_FILE"
import json

with open('Pipfile.lock') as lockfile:
    packages = json.load(lockfile)['default']

for name, package in packages.items():
    dependency = f"{name}{package['version']}"
    if name == 'psycopg':
        dependency = f"psycopg[binary]{package['version']}"
    print(dependency)
PY
"$VENV_DIR/bin/python" -m pip install -r "$REQUIREMENTS_FILE"

echo
printf 'Setup complete. Activate the environment with: source %s/bin/activate\n' "$VENV_DIR"
printf 'Start the site with: make run\n'
