#!/bin/sh
set -eu
WS_PORT="${PORT:-7002}"
GAME_DIR="/opt/morgana/games/${GAME:-morgana-farms}"
DATA_DIR="${DATA_DIR:-/data}"
mkdir -p "$DATA_DIR"
echo "Starting Morgana Server for ${GAME:-morgana-farms} on WS port ${WS_PORT} (data: ${DATA_DIR})..."
exec /opt/morgana/sdk/bin/morgana-server --game "$GAME_DIR" --data "$DATA_DIR" --web --ws-port "$WS_PORT" --port 7001
