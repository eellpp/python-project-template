#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PID_FILE="$ROOT_DIR/.uvicorn.pid"

if [[ ! -f "$PID_FILE" ]]; then
  echo "No running uvicorn instance found (missing $PID_FILE)." >&2
  exit 1
fi

PID="$(cat "$PID_FILE")"
if ! kill -0 "$PID" 2>/dev/null; then
  echo "Process $PID is not running. Cleaning up stale PID file." >&2
  rm -f "$PID_FILE"
  exit 1
fi

kill "$PID"
rm -f "$PID_FILE"
echo "Stopped FastAPI app (PID $PID)"
