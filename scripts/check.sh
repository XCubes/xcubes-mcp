#!/usr/bin/env bash
# Checks that what the README says still matches the live service:
# the server answers and asks for sign-in, and every xcubes.net link works.
set -uo pipefail
cd "$(dirname "$0")/.."
fail=0
check() { # label, expected, actual
  if [ "$2" = "$3" ]; then echo "ok    $1"; else echo "FAIL  $1 (expected $2, got $3)"; fail=1; fi
}
status() { curl -sSL --retry 3 --max-time 60 -o /dev/null -w '%{http_code}' "$@"; }

servers=$(grep -ohE 'https://[^ "]+/api/mcp' README.md .mcp.json | sort -u)
check "README and .mcp.json name one server URL" 1 "$(printf '%s\n' "$servers" | grep -c .)"
server=$(printf '%s\n' "$servers" | head -n 1)
check "$server asks for sign-in" 401 \
  "$(status -X POST -H 'content-type: application/json' -d '{"jsonrpc":"2.0","id":1,"method":"tools/list"}' "$server")"
resource=$(curl -sS --retry 3 --max-time 60 "${server%/api/mcp}/.well-known/oauth-protected-resource/api/mcp" \
  | grep -oE '"resource":"[^"]+"' | cut -d'"' -f4)
check "sign-in metadata names the same URL" "$server" "$resource"

while read -r url; do
  check "$url" 200 "$(status "$url")"
done < <(grep -oE 'https://www\.xcubes\.net[^) ]*' README.md | sort -u)

exit "$fail"
