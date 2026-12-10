#!/usr/bin/env bash
# Copies the agentic workflow (skills, agents, .claude/workflow) from the plugin into a project.
# Usage: install.sh <project root> [--dry-run] [--force]
# Without --force, files that already exist in the project are kept and listed as skipped.

src="$(cd "$(dirname "$0")/../.." && pwd)/.claude"
dst_root="$1"
shift
dry=0
force=0
for arg in "$@"; do
  case "$arg" in
    --dry-run) dry=1 ;;
    --force) force=1 ;;
  esac
done

if [ -z "$dst_root" ] || [ ! -d "$dst_root" ]; then
  echo "error: project root '$dst_root' does not exist" >&2
  exit 1
fi
dst="$dst_root/.claude"

copied=0
skipped=0
for part in skills agents workflow; do
  [ -d "$src/$part" ] || continue
  while IFS= read -r file; do
    rel="${file#"$src"/}"
    target="$dst/$rel"
    if [ -e "$target" ] && [ "$force" -eq 0 ]; then
      if cmp -s "$file" "$target"; then
        echo "same: .claude/$rel"
      else
        echo "skip: .claude/$rel"
        skipped=$((skipped + 1))
      fi
      continue
    fi
    echo "copy: .claude/$rel"
    copied=$((copied + 1))
    if [ "$dry" -eq 0 ]; then
      mkdir -p "$(dirname "$target")"
      cp "$file" "$target"
    fi
  done < <(find "$src/$part" -type f | sort)
done

echo "copied: $copied, skipped (different file already in project): $skipped"