#!/usr/bin/env bash
# SessionStart hook of the installer plugin.
# In a git repo without the copied workflow, tells the agent to offer /install-workflow.
# Silent outside git repos, in repos with .claude/workflow/ and in repos the user declined.
# Usage: session-check.sh            (hook)
#        session-check.sh --decline <repo root>   (remember that the user declined)

declined="$HOME/.claude/agentic-workflow-declined"

if [ "$1" = "--decline" ]; then
  [ -n "$2" ] || exit 1
  mkdir -p "$(dirname "$declined")"
  echo "$(cd "$2" && pwd -P)" >> "$declined"
  echo "declined: $2"
  exit 0
fi

start="${CLAUDE_PROJECT_DIR:-$PWD}"
root=$(git -C "$start" rev-parse --show-toplevel 2>/dev/null) || exit 0
root=$(cd "$root" && pwd -P)

[ -d "$root/.claude/workflow" ] && exit 0
if [ -f "$root/.claude-plugin/plugin.json" ] && grep -q '"name"[[:space:]]*:[[:space:]]*"workflow"' "$root/.claude-plugin/plugin.json"; then
  exit 0
fi
if [ -f "$declined" ] && grep -Fxq "$root" "$declined"; then
  exit 0
fi

decline_cmd="bash \"$(cd "$(dirname "$0")" && pwd -P)/session-check.sh\" --decline \"$root\""

if [ -f "$root/.claude/workflow.json" ]; then
  state="Repo $root používá agentic workflow ze staré verze pluginu, která už pravidla ani skills nedodává. Na začátku své první odpovědi to uživateli jednou větou řekni a nabídni převod: workflow se zkopíruje do projektu, dokumentace zůstane."
elif [ -f "$root/.claude/hooks/architecture-status.sh" ] || [ -f "$root/.claude/workflow-sync-point" ]; then
  state="V repu $root je stará zkopírovaná verze agentic workflow. Na začátku své první odpovědi to uživateli jednou větou řekni a nabídni převod na aktuální verzi."
else
  state="V repu $root není agentic workflow (spec-driven postup: požadavky, specy, návrh, implementace po úkolech). Na začátku své první odpovědi uživateli jednou větou nabídni, že ho do projektu nainstaluješ a nastavíš."
fi

echo "# Instalátor agentic workflow"
echo "$state"
echo "- Když uživatel výslovně souhlasí, spusť skill workflow:install-workflow."
echo "- Když odmítne, spusť $decline_cmd a v tomto repu už instalaci nenabízej."
echo "- Když neodpoví nebo řeší něco jiného, nabídku neopakuj a pokračuj v jeho práci. Bez souhlasu nic neinstaluj."
exit 0