# agentic-workflow

Repo pluginu `workflow` pro Claude Code a zároveň jeho marketplace (`agentic-workflow`). Plugin dává libovolnému projektu spec-driven workflow: setup, návrh, implementaci, architekturu mezi moduly a skills podle stacku.

## Struktura
- `.claude-plugin/`: `plugin.json` (manifest) a `marketplace.json` (plugin je kořen repa, `source: "./"`). Komponenty jsou v `.claude/`, cesty k nim uvádí `plugin.json` (`skills`, `agents`, `hooks`). Nového agenta přidej i do pole `agents`.
- `.claude/rules/`: pravidla, která hook na začátku sezení vypíše do kontextu. `core.md` vždy, k tomu soubor podle režimu (`single`, `monorepo`, `multirepo`). Zástupné texty `{{ARCH_REPO}}`, `{{ARCH_BRANCH}}`, `{{SYSTEM_DOCS}}` doplní hook z `.claude/workflow.json` projektu.
- `.claude/hooks/hooks.json`: hooky pluginu. `.claude/scripts/session-start.sh`: hook SessionStart. `.claude/scripts/detect-stack.sh`: štítky stacku pro `.claude/skills/add-skills/catalog.md`.
- `.claude/skills/`: skills pluginu, uživatel je volá jako `/<skill>` (plný název `workflow:<skill>` jen při kolizi s jiným skillem). V tomto repu je Claude Code načte i jako skills projektu, takže je při vývoji vidíš dvakrát.
- `.claude/agents/`: agenti pluginu (`workflow:<agent>`).
- `.claude/templates/project/`: soubory, které setup zapíše do projektu nebo modulu. `.claude/templates/system/`: architektura systému (repo architektury nebo `docs/system/` v monorepu).

## Pravidla
- Workflow je univerzální. Nic specifického pro jeden produkt nebo firmu sem nepatří, to patří do `CLAUDE.md` projektu.
- Výstup hooku má limit 10 000 znaků. Po změně `.claude/rules/` ověř délku: `CLAUDE_PROJECT_DIR=<testovací projekt> bash .claude/scripts/session-start.sh | wc -m`.
- Změna v `.claude/templates/` nebo ve formátu `.claude/workflow.json` nebo `.claude/workflow-sync-point` je commit typu „projekt“: `/update-workflow` ho v projektech převádí. Popiš v commit message, co se mění a jak převést existující obsah.
- Skripty jsou v bashi a musí běžet v Git Bash na Windows, na macOS a Linuxu. Nepoužívej `jq` ani GNU specifické přepínače.
- Do katalogu skills přidávej jen oficiální repozitáře výrobců a jen skills, které v repu opravdu existují.
- Nepoužívej dlouhé pomlčky (— ani –). Místo nich čárka, dvojtečka, tečka nebo spojovník.

## Jazyk
- Skripty a komentáře v nich anglicky.
- Skills, pravidla, šablony a dokumentace česky.

## Ověření
- `claude plugin validate .`
- Lokální test: `/plugin marketplace add <cesta k repu>` a `/plugin install workflow@agentic-workflow`, pak `/setup-workflow` v prázdném testovacím repu.