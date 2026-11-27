#!/usr/bin/env bash
# Builds dist/findmyfuture-<version>.zip for upload at https://platform.openai.com/plugins.
# The ZIP holds the Codex package only. The script removes the Claude manifest and the
# "type" key of .mcp.json, because the Codex format of .mcp.json has only "url".
set -euo pipefail
cd "$(dirname "$0")/.."
src=plugins/findmyfuture
version=$(python3 -c "import json;print(json.load(open('$src/.codex-plugin/plugin.json'))['version'])")
out="$PWD/dist/findmyfuture-$version.zip"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cp -R "$src/." "$tmp/"
rm -rf "$tmp/.claude-plugin"
find "$tmp" -name .DS_Store -delete
python3 - "$tmp/.mcp.json" <<'PY'
import json, sys
path = sys.argv[1]
data = json.load(open(path))
for server in data["mcpServers"].values():
    server.pop("type", None)
json.dump(data, open(path, "w"), indent=2)
PY
mkdir -p dist
rm -f "$out"
(cd "$tmp" && zip -qr "$out" .)
unzip -l "$out"
