# agentic-workflow

Repo agentic workflow pro Claude Code, jeho instalačního pluginu `workflow` a marketplace (`agentic-workflow`). Workflow dává libovolnému projektu spec-driven postup: setup, návrh, implementaci, architekturu mezi moduly a skills podle stacku. Celé se kopíruje do projektu a každý projekt se aktualizuje zvlášť.

## Struktura
Co je v `.claude/` (kromě `settings*.json`), se kopíruje 1:1 do `.claude/` projektu. Cesta v repu je tedy stejná jako cesta v projektu.
- `.claude/skills/`: skills workflow, v projektu je uživatel volá jako `/<skill>`. V tomto repu je Claude Code načte jako skills projektu.
- `.claude/agents/`: agenti workflow (`design-critic` pro návrhy, `ui-critic` pro slepou kontrolu snímků UI).
- `.claude/workflow/rules/`: pravidla, která hook na začátku sezení vypíše do kontextu. `core.md` vždy, k tomu soubor podle režimu (`single`, `monorepo`, `multirepo`) a `frontend.md` u projektů s UI. Zástupné texty `{{ARCH_REPO}}`, `{{ARCH_BRANCH}}`, `{{SYSTEM_DOCS}}` doplní hook z `.claude/workflow.json` projektu. Nejsou v `.claude/rules/`, aby je Claude Code nenačítal sám bez ohledu na režim.
- `.claude/workflow/scripts/session-start.sh`: hook SessionStart, zapíná ho `.claude/settings.json` projektu (u lokální instalace `.claude/settings.local.json`). Příkaz hooku nejdřív ověří, že skript existuje, aby hook neselhal v klonu bez workflow. `detect-stack.sh`: štítky stacku pro `.claude/skills/add-skills/catalog.md`. `apply-models.sh`: zapíše řádek `model:` ve frontmatteru skills a agentů podle výchozích modelů v `.claude/workflow/models.txt` a přepisů `"model.<název>"` v `.claude/workflow.json` projektu.
- `.claude/workflow/templates/project/`: soubory, které setup zapíše do projektu nebo modulu. `templates/system/`: architektura systému (repo architektury nebo `docs/system/` v monorepu).
- `bootstrap/`: instalační plugin, do projektu se nekopíruje. `hooks.json` spouští `install-workflow/session-check.sh`, který v git repu bez workflow řekne agentovi, ať instalaci nabídne (odmítnutá repa si pamatuje v `~/.claude/agentic-workflow-declined`). `install-workflow/` (skill, `install.sh` kopíruje workflow a s `--local` zapíše jeho cesty do `.gitignore` projektu, `plugin-version.sh` vrací commit pluginu), `update-workflow/` (jen odkaz na `.claude/skills/update-workflow/SKILL.md` v pluginu, postup nekopíruj) a `port-workflow/`.
- `.claude-plugin/`: `plugin.json` (manifest, `skills` ukazuje na `bootstrap/`) a `marketplace.json` (plugin je kořen repa, `source: "./"`).

## Pravidla
- Workflow je univerzální. Nic specifického pro jeden produkt nebo firmu sem nepatří, to patří do `CLAUDE.md` projektu.
- Skills a pravidla workflow odkazují na soubory v projektu (`.claude/workflow/...`), nikdy na `${CLAUDE_PLUGIN_ROOT}`. Ten smí používat jen `bootstrap/`.
- Výstup hooku má limit 10 000 znaků. Po změně `.claude/workflow/rules/` ověř délku: `CLAUDE_PROJECT_DIR=<testovací projekt> bash .claude/workflow/scripts/session-start.sh | wc -m`.
- Změna v `.claude/skills/`, `.claude/agents/` nebo `.claude/workflow/` je commit typu „workflow“: `/update-workflow` ji v projektu zkopíruje a vlastní úpravy projektu zachová.
- Změna v `.claude/workflow/templates/`, ve formátu `.claude/workflow.json`, `.claude/workflow-sync-point` nebo hooku v `.claude/settings.json` projektu je navíc commit typu „projekt“: `/update-workflow` ji převádí do dokumentace projektu. Popiš v commit message, co se mění a jak převést existující obsah.
- Každý skill a agent workflow má doporučený model ve frontmatteru a stejný v `.claude/workflow/models.txt`. Skutečný model volí agent podle úkolu a `.claude/workflow/models.md`, na který každý skill odkazuje. Při přidání skillu nebo agenta nebo změně doporučeného modelu uprav frontmatter, `models.txt` i tabulku v `models.md` a ověř: `bash .claude/workflow/scripts/apply-models.sh --check .`.
- Skripty jsou v bashi a musí běžet v Git Bash na Windows, na macOS a Linuxu. Nepoužívej `jq` ani GNU specifické přepínače.
- Do katalogu skills přidávej jen oficiální repozitáře výrobců a jen skills, které v repu opravdu existují.
- Nepoužívej dlouhé pomlčky (— ani –). Místo nich čárka, dvojtečka, tečka nebo spojovník.

## Jazyk
- Skripty a komentáře v nich anglicky.
- Skills, pravidla, šablony a dokumentace česky.

## Ověření
- `claude plugin validate .`
- Lokální test: `/plugin marketplace add <cesta k repu>` a `/plugin install workflow@agentic-workflow`, pak `/install-workflow` v prázdném testovacím repu.