#!/usr/bin/env bash
set -euo pipefail

ES_URL="${ES_URL:-http://localhost:9200}"
USER="${ES_USER:-elastic}"
PASS="${ELASTIC_PASSWORD:-changeme}"

auth=(-u "${USER}:${PASS}")

echo "Waiting for Elasticsearch..."
until curl -fsS "${auth[@]}" "$ES_URL/_cluster/health" >/dev/null; do sleep 5; done

echo "Creating ILM policy logs-policy"
curl -fsS "${auth[@]}" -X PUT "$ES_URL/_ilm/policy/logs-policy" \
  -H 'Content-Type: application/json' -d '{
  "policy": {
    "phases": {
      "hot": { "actions": { "rollover": { "max_primary_shard_size": "10gb", "max_age": "7d" } } },
      "delete": { "min_age": "30d", "actions": { "delete": {} } }
    }
  }
}'

echo "Creating index template logs-template"
curl -fsS "${auth[@]}" -X PUT "$ES_URL/_index_template/logs-template" \
  -H 'Content-Type: application/json' -d '{
  "index_patterns": ["logs-*", "nginx-logs-*"],
  "template": {
    "settings": { "index.lifecycle.name": "logs-policy" }
  }
}'

echo "Setup complete. Open Kibana at http://localhost:5601"
