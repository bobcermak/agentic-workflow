#!/usr/bin/env bash
# Prints the full commit hash of the running workflow plugin, or nothing when unknown.

plugin_root="${CLAUDE_PLUGIN_ROOT:-$(cd "$(dirname "$0")/../.." && pwd)}"
installed="$HOME/.claude/plugins/installed_plugins.json"

if [ -f "$plugin_root/.claude-plugin/plugin.json" ] && prefix=$(git -C "$plugin_root" rev-parse --show-prefix 2>/dev/null) && [ -z "$prefix" ]; then
  git -C "$plugin_root" rev-parse HEAD
  exit 0
fi

if [ -f "$installed" ]; then
  short=$(basename "$plugin_root")
  sha=$(grep -o "\"gitCommitSha\"[[:space:]]*:[[:space:]]*\"$short[0-9a-f]*\"" "$installed" | head -n 1 | sed 's/.*"\([0-9a-f]*\)"$/\1/')
  [ -n "$sha" ] && echo "$sha"
fi