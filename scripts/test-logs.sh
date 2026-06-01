#!/usr/bin/env bash
set -euo pipefail

for i in $(seq 1 20); do
  logger -t elk-demo "sample log message $i level=info"
  echo "{\"level\":\"info\",\"msg\":\"test event $i\",\"service\":\"demo\"}" | nc -q1 localhost 5000 2>/dev/null || \
    curl -fsS -X POST "http://localhost:5000" -H 'Content-Type: application/json' \
      -d "{\"level\":\"info\",\"msg\":\"test event $i\"}" 2>/dev/null || true
  sleep 0.2
done

echo "Generated sample logs"
