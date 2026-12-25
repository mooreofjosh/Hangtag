#!/usr/bin/env bash
# Maps Hangtag's code with Graphify (https://github.com/Graphify-Labs/graphify) into graphify-out/.
# Graphify skips scripts inside an .html file, so this hands it the script on its own, on the same line numbers as index.html.
# Runs on this machine only: no AI model, no API key. Run it again after changing index.html.
set -euo pipefail
cd "$(dirname "$0")/.."
export PATH="$HOME/.local/bin:$PATH"
command -v graphify >/dev/null || uv tool install -q graphifyy==0.9.133
src=$(mktemp -d); trap 'rm -rf "$src"' EXIT
python3 - "$src/index.js" <<'PY'
import re, sys
s, out, at = open('index.html', encoding='utf-8').read(), '', 0
for m in re.finditer(r'<script(?![^>]*src)[^>]*>([\s\S]*?)</script>', s):
    out += '\n' * s.count('\n', at, m.start(1)) + m[1]
    at = m.end(1)
open(sys.argv[1], 'w', encoding='utf-8').write(out)
PY
(cd "$src" && graphify update . >build.log 2>&1) || { cat "$src/build.log"; exit 1; }
mkdir -p graphify-out
cp "$src"/graphify-out/{graph.json,graph.html,GRAPH_REPORT.md} graphify-out/
echo "Mapped index.html. Try: graphify explain renderAll"
