#!/usr/bin/env bash
# Read-only check: list the tools an MCP server exposes through your gateway.
# Usage: GATEWAY_URL=https://<host>/deepwiki/ ./scripts/tools-list.sh
set -euo pipefail
: "${GATEWAY_URL:?set GATEWAY_URL (see .env.example)}"
curl -s -X POST "$GATEWAY_URL" \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json, text/event-stream' \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list"}'
