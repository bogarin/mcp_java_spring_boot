#!/usr/bin/env bash
set -euo pipefail

# Base server URL (no path). Defaults to http://localhost:8080
BASE="${1:-http://localhost:8080}"

# Candidate SSE endpoints (try in order)
SSE_CANDIDATES=(
  "$BASE/sse"
  "$BASE/mcp/sse"
)

SESSION_ID=""
SSE_URL=""

for url in "${SSE_CANDIDATES[@]}"; do
  echo "Probing SSE: $url"
  HEADERS=$(curl -sS -D - -o /dev/null -H 'Accept: text/event-stream' --max-time 3 "$url" || true)
  STATUS=$(printf "%s" "$HEADERS" | head -n1 | awk '{print $2}')
  SID=$(printf "%s" "$HEADERS" | awk 'BEGIN{IGNORECASE=1} /^X-Session-Id:/ {print $2}' | tr -d '\r\n')
  if [ "${STATUS:-}" = "200" ] && [ -n "${SID:-}" ]; then
    SSE_URL="$url"
    SESSION_ID="$SID"
    break
  fi
done

if [ -z "$SESSION_ID" ]; then
  echo "Could not find SSE endpoint or X-Session-Id. Tried: ${SSE_CANDIDATES[*]}" >&2
  exit 1
fi

echo "Using SSE URL: $SSE_URL"
echo "Using X-Session-Id: $SESSION_ID"

# Candidate message endpoints (try in order)
MSG_CANDIDATES=(
  "$BASE/mcp/message"
  "$BASE/message"
)

INIT_PAYLOAD='{
  "jsonrpc":"2.0",
  "id":"1",
  "method":"initialize",
  "params":{
    "protocolVersion":"2024-11-05",
    "clientInfo":{"name":"sse-client","version":"1.0.0"},
    "capabilities":{"tools":{},"resources":{},"prompts":{},"logging":{}}
  }
}'

for murl in "${MSG_CANDIDATES[@]}"; do
  echo "Posting initialize to: $murl"
  CODE=$(curl -sS -o /tmp/mcp_init_body.$$ -w '%{http_code}' -X POST "$murl" \
    -H 'Content-Type: application/json' \
    -H "X-Session-Id: $SESSION_ID" \
    -d "$INIT_PAYLOAD") || true
  echo "HTTP $CODE"
  cat /tmp/mcp_init_body.$$
  rm -f /tmp/mcp_init_body.$$
  if [ "$CODE" = "200" ]; then
    echo "--- Initialize OK via $murl"
    exit 0
  fi
done

echo "--- Initialize failed on all candidate message endpoints." >&2
exit 2
