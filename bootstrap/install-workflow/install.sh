#!/usr/bin/env bash
# Copies the agentic workflow (skills, agents, .claude/workflow) from the plugin into a project.
# Usage: install.sh <project root> [--dry-run] [--force] [--local]
# Without --force, files that already exist in the project are kept and listed as skipped.
# With --local, the workflow stays only on this machine: its paths are added to the
# project's .gitignore and files git already tracks are listed as "tracked:".

src="$(cd "$(dirname "$0")/../.." && pwd)/.claude"
dst_root="$1"
shift
dry=0
force=0
local_mode=0
for arg in "$@"; do
  case "$arg" in
    --dry-run) dry=1 ;;
    --force) force=1 ;;
    --local) local_mode=1 ;;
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

[ "$local_mode" -eq 1 ] || exit 0

# Paths of the workflow in the project: one entry per workflow skill and agent, so
# third-party skills and the project's own agents stay in git.
entries=()
for d in "$src"/skills/*/; do
  [ -d "$d" ] && entries+=(".claude/skills/$(basename "$d")/")
done
for f in "$src"/agents/*; do
  [ -f "$f" ] && entries+=(".claude/agents/$(basename "$f")")
done
entries+=(".claude/workflow/" ".claude/workflow.json" ".claude/workflow-sync-point" ".claude/settings.local.json")

gitignore="$dst_root/.gitignore"
missing=()
for e in "${entries[@]}"; do
  if [ -f "$gitignore" ] && tr -d '\r' < "$gitignore" | grep -Fxq "$e"; then
    continue
  fi
  missing+=("$e")
done

for e in "${missing[@]}"; do echo "gitignore: $e"; done
if [ "$dry" -eq 0 ] && [ ${#missing[@]} -gt 0 ]; then
  # Start on a new line when the file does not end with one.
  if [ -s "$gitignore" ] && [ -n "$(tail -c 1 "$gitignore")" ]; then
    echo >> "$gitignore"
  fi
  {
    echo
    echo "# Agentic workflow, installed only on this machine"
    for e in "${missing[@]}"; do echo "$e"; done
  } >> "$gitignore"
fi
echo "gitignore entries added: ${#missing[@]}"

# Files git already tracks stay in the repo until they are removed from the index.
if git -C "$dst_root" rev-parse --git-dir >/dev/null 2>&1; then
  git -C "$dst_root" ls-files -- "${entries[@]}" | while IFS= read -r t; do
    echo "tracked: $t"
  done
fi
exit 0
