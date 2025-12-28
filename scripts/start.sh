#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PID_FILE="$ROOT_DIR/.uvicorn.pid"
HOST="127.0.0.1"
PORT="8000"

usage() {
  cat <<EOF
Usage: $(basename "$0") [--port <port>] [--external] [--help]
  --port <port>   Port to listen on (default: 8000)
  --external      Bind to 0.0.0.0 (default: 127.0.0.1)
  --help          Show this message
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --port)
      PORT="${2:-}"
      if [[ -z "$PORT" ]]; then
        echo "Error: --port requires a value" >&2
        exit 1
      fi
      shift 2
      ;;
    --external)
      HOST="0.0.0.0"
      shift
      ;;
    --help|-h)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage
      exit 1
      ;;
  esac
done

if [[ -f "$PID_FILE" ]] && kill -0 "$(cat "$PID_FILE")" 2>/dev/null; then
  echo "Uvicorn already running (PID $(cat "$PID_FILE")). Stop it first." >&2
  exit 1
fi

cd "$ROOT_DIR"
uvicorn project_template.application:app --host "$HOST" --port "$PORT" &
PID=$!
echo "$PID" > "$PID_FILE"
echo "Started FastAPI app on $HOST:$PORT (PID $PID)"
