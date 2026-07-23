#!/usr/bin/env bash
set -euo pipefail

SOCKET_PATH="/tmp/playitd.sock"
LOG_PATH="/tmp/playitd.log"
PID_FILE="/tmp/playitd.pid"

mkdir -p /tmp

if [ -f "$PID_FILE" ]; then
  old_pid="$(cat "$PID_FILE" 2>/dev/null || true)"
  if [ -n "$old_pid" ] && kill -0 "$old_pid" 2>/dev/null; then
    echo "Playit daemon already running with PID $old_pid"
    exit 0
  fi
fi

nohup /usr/bin/playitd --socket-path "$SOCKET_PATH" >"$LOG_PATH" 2>&1 &
echo $! > "$PID_FILE"
sleep 2
/usr/bin/playit --socket-path "$SOCKET_PATH" status || true
