#!/bin/sh
set -eu

# Puma leaves its PID behind when the container is stopped or restarted with a
# bind-mounted /app. Remove the stale file so Rails does not refuse to start.
rm -f /app/tmp/pids/server.pid

exec "$@"
