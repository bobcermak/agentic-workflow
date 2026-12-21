#!/usr/bin/env bash
# Extract images the user pasted into the chat from the Claude Code session transcript.
# Usage: extract-pasted-images.sh [--all] [--transcript FILE] OUTDIR
#   default: images from the last user message that contains pasted images
#   --all:   images from every such message in the session
# Prints the path of every written file. Exit 1: transcript not found, 2: no pasted image.
# The transcript format is internal to Claude Code and may change; on failure ask for the file instead.
set -u

all=0
transcript=""
while [ $# -gt 0 ]; do
  case "$1" in
    --all) all=1; shift ;;
    --transcript) transcript="${2:-}"; shift 2 ;;
    *) break ;;
  esac
done
outdir="${1:-}"
[ -n "$outdir" ] || { echo "usage: extract-pasted-images.sh [--all] [--transcript FILE] OUTDIR" >&2; exit 1; }

if [ -z "$transcript" ]; then
  sid="${CLAUDE_CODE_SESSION_ID:-}"
  [ -n "$sid" ] || { echo "CLAUDE_CODE_SESSION_ID is not set, pass --transcript" >&2; exit 1; }
  for f in "$HOME"/.claude/projects/*/"$sid".jsonl; do
    [ -f "$f" ] && transcript="$f"
  done
fi
[ -f "$transcript" ] || { echo "transcript not found: $transcript" >&2; exit 1; }

b64decode() { base64 -d 2>/dev/null || base64 -D; }

# Pasted images are in user messages tagged with "imagePasteIds";
# images returned by tools sit inside tool_result blocks and are skipped.
if [ "$all" -eq 1 ]; then
  lines=$(grep '"imagePasteIds"' "$transcript")
else
  lines=$(grep '"imagePasteIds"' "$transcript" | tail -n 1)
fi
[ -n "$lines" ] || { echo "no pasted image found in the transcript" >&2; exit 2; }

mkdir -p "$outdir"
stamp=$(date +%Y%m%d-%H%M%S)
printf '%s\n' "$lines" \
  | grep -o '"type":"image","source":{[^}]*}' \
  | {
      n=0
      while IFS= read -r blk; do
        n=$((n + 1))
        ext=$(printf '%s' "$blk" | sed -n 's/.*"media_type":"image\/\([a-z]*\)".*/\1/p')
        [ "$ext" = "jpeg" ] && ext=jpg
        [ -n "$ext" ] || ext=png
        out="$outdir/pasted-$stamp-$n.$ext"
        printf '%s' "$blk" | sed -n 's/.*"data":"\([^"]*\)".*/\1/p' | tr -d '\\' | b64decode > "$out"
        if [ -s "$out" ]; then echo "$out"; else rm -f "$out"; echo "decoding image $n failed" >&2; fi
      done
      [ "$n" -gt 0 ] || { echo "no pasted image found in the transcript" >&2; exit 2; }
    }