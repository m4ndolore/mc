#!/usr/bin/env bash
# Build upload files for people who install by hand:
#   dist/<plugin>.plugin   Customize > Plugins > Add > Upload plugin
#   dist/<skill>-skill.zip Customize > Skills > + > Upload a skill
#   dist/gemini/<plugin>.tar.gz
#                          Gemini CLI extension: attach as the only asset
#                          of the GitHub release (see README)
set -euo pipefail
cd "$(dirname "$0")"
python3 -m unittest discover -s tests -q
rm -rf dist
mkdir -p dist/gemini
for plugin in plugins/*/; do
  # Name dist files after the plugin, not its folder: plugins/mc-capture holds
  # mc-defense-funding (see README).
  name=$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["name"])' "${plugin}.claude-plugin/plugin.json")
  (cd "$plugin" && zip -qr "../../dist/${name}.plugin" . -x '*.DS_Store')
  tar -czf "dist/gemini/${name}.tar.gz" -C "$plugin" --exclude '.DS_Store' --exclude '.claude-plugin' --exclude '.mcp.json' .
  for dir in "$plugin"skills/*/; do
    skill=$(basename "$dir")
    (cd "${plugin}skills" && zip -qr "../../../dist/${skill}-skill.zip" "$skill" -x '*.DS_Store')
  done
done
ls -lR dist
