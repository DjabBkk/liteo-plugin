#!/bin/sh
# Builds dist/liteo-openai.zip for the ChatGPT plugin directory (platform.openai.com/plugins).
# The shared plugin.json stays spec-clean; this adds the com.openai extension only inside the ZIP.
set -eu
cd "$(dirname "$0")/.."
rm -rf dist/openai && mkdir -p dist/openai/assets dist/openai/skills
python3 - <<'PY'
import json
p = json.load(open("plugin.json"))
p["extensions"] = {"com.openai": json.load(open("openai/openai-extension.json"))}
json.dump(p, open("dist/openai/plugin.json", "w"), indent=2)
PY
cp mcp.json dist/openai/mcp.json
cp -R skills/liteo dist/openai/skills/
cp assets/logo.png assets/icon.png dist/openai/assets/
(cd dist/openai && rm -f ../liteo-openai.zip && zip -qr ../liteo-openai.zip .)
cp dist/liteo-openai.zip openai/liteo-openai.zip
echo "dist/liteo-openai.zip"
