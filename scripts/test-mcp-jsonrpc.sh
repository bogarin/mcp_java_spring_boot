#!/usr/bin/env bash
set -euo pipefail

URL="${1:-http://localhost:8080/mcp/jsonrpc}"

echo "Posting MCP initialize (JSON-RPC) to: $URL"
curl -i -X POST "$URL" \
  -H 'Content-Type: application/json' \
  -d '{
    "jsonrpc":"2.0",
    "id":"1",
    "method":"initialize",
    "params":{
      "protocolVersion":"2024-11-05",
      "clientInfo":{"name":"copilot-vscode","version":"1.0.0"},
      "capabilities":{"tools":{},"resources":{},"prompts":{},"logging":{}}
    }
  }'

echo "\n--- If this returned 200 with a result, JSON-RPC endpoint is correct."

