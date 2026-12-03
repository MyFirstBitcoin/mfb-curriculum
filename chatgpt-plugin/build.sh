#!/bin/sh
# Builds my-first-bitcoin-chatgpt-plugin.zip for ChatGPT (Plugins > Upload new version).
# The skill is the same one as skills/my-first-bitcoin-companion: edit it there, never here.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
out="$here/my-first-bitcoin-chatgpt-plugin.zip"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp "$here/plugin.json" "$work/"
cp -R "$here/.codex-plugin" "$here/assets" "$work/"
mkdir -p "$work/skills"
cp -R "$here/../skills/my-first-bitcoin-companion" "$work/skills/"
cp -R "$here/skill-extras/." "$work/skills/my-first-bitcoin-companion/"
rm -f "$out"
(cd "$work" && zip -qrX "$out" plugin.json .codex-plugin assets skills)
echo "$out"
