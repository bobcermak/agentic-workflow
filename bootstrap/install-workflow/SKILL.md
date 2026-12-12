---
name: install-workflow
description: Nakopíruje agentic workflow (skills, agenta design-critic, pravidla, šablony, skripty) do projektu, zapne jeho hook a pokračuje setupem. Převede i projekt se starou verzí workflow. Použij, když uživatel souhlasí s instalací, kterou nabízíš po hlášení hooku instalátoru, nebo když o instalaci workflow požádá sám nebo zavolá /install-workflow. Bez jeho souhlasu nespouštěj.
argument-hint: [název projektu]
---

Instaluješ workflow do projektu: $ARGUMENTS

Workflow žije v projektu: `.claude/skills/`, `.claude/agents/` a `.claude/workflow/` (pravidla, šablony, skripty). Tento plugin je jen instalátor. Spusť se jen po výslovném souhlasu uživatele v chatu. Neměň kód projektu a nic nezapisuj, dokud uživatel neschválí plán.

## 1. Průzkum
- Kořen projektu je kořen git repa v aktuálním adresáři (`git rev-parse --show-toplevel`), jinak aktuální adresář. Když jde o repo samotného pluginu (`.claude-plugin/plugin.json` s názvem `workflow`), řekni to a skonči.
- Spusť `bash "${CLAUDE_PLUGIN_ROOT}/bootstrap/install-workflow/install.sh" "<kořen>" --dry-run` a zjisti, co se zkopíruje (`copy`), co už v projektu stejně je (`same`) a co by se přepsalo (`skip`).
- Zjisti stav projektu:
  - **nový**: bez `.claude/workflow.json`,
  - **plugin**: `.claude/workflow.json` je, ale chybí `.claude/workflow/`; projekt používal workflow jako plugin,
  - **stará kopie**: `.claude/hooks/architecture-status.sh` nebo zkopírované skills bez `.claude/workflow/`,
  - **nainstalovaný**: `.claude/workflow/` už je; řekni, že novou verzi převezme `/update-workflow`. Když uživatel výslovně chce převést projekt na lokální instalaci, pokračuj režimem **jen lokálně** (zkopíruje se jen to, co chybí). Jinak skonči.
- Zjisti režim instalace. Zeptej se nástrojem pro otázky s možnostmi (AskUserQuestion), pokud to uživatel už neřekl:
  - **do gitu (doporučeno)**: workflow je v gitu projektu a má ho každý, kdo repo naklonuje,
  - **jen lokálně**: workflow je jen na tomto počítači. Hodí se pro sdílené repo (škola, tým), kde ho ostatní nechtějí. Soubory workflow jdou do `.gitignore`, hook do `.claude/settings.local.json`.

## 2. Plán a schválení
Ukaž uživateli:
- režim instalace,
- kolik souborů se zkopíruje a do kterých složek,
- jen lokálně: řádky, které se přidají do `.gitignore` (`gitignore:` z dry-runu, spusť ho s `--local`), a soubory, které git už sleduje (`tracked:`). Ty navrhni vyřadit z gitu přes `git rm -r --cached <cesty>` (soubory na disku zůstanou) a řekni, že ostatním se při příštím `git pull` z disku smažou,
- soubory `skip`: u každého stručný rozdíl. U stavu **stará kopie** doporuč je přepsat (`--force`), protože setup pak převede obsah specifický pro projekt. Jinak je nech a řekni, že je projekt upravil,
- úpravu `.claude/settings.json`, u lokální instalace `.claude/settings.local.json` (níže),
- co bude dál: setup v projektu.

Zastav se a počkej na výslovné schválení. Zeptej se nástrojem pro otázky s možnostmi (AskUserQuestion), aby uživatel odpovídal Enterem: první možnost „Schválit (doporučeno)“, u souborů `skip` i „Schválit i s přepsáním“. Zvolená možnost je výslovné schválení. Výjimka: stav je **nový**, žádný soubor není `skip` a uživatel už souhlasil s nabídkou instalace. Pak plán jen ve dvou větách shrň a pokračuj, jeho souhlas platí.

## 3. Zápis
1. Spusť `install.sh` bez `--dry-run`, s `--force` jen když to uživatel schválil, u lokální instalace s `--local`. Jen lokálně: když uživatel schválil vyřazení sledovaných souborů, spusť `git rm -r --cached` na cesty `tracked:`. Nic necommituj.
2. Do `.claude/settings.json` projektu, u lokální instalace do `.claude/settings.local.json`, doplň hook. Existující obsah zachovej, jen ho slouč. Příkaz nejdřív ověří, že skript existuje, takže hook neselže v klonu, kde workflow chybí:
   ```json
   {
     "hooks": {
       "SessionStart": [
         { "hooks": [ { "type": "command", "command": "f=\"$CLAUDE_PROJECT_DIR/.claude/workflow/scripts/session-start.sh\"; [ -f \"$f\" ] && bash \"$f\" || true", "timeout": 20 } ] }
       ]
     }
   }
   ```
   Hook workflow, který už v souboru je (i starý tvar `bash "$CLAUDE_PROJECT_DIR/.claude/workflow/scripts/session-start.sh"`), nahraď tímto, nepřidávej druhý. Jen lokálně: když je hook workflow v `.claude/settings.json`, přesuň ho do `.claude/settings.local.json`, ostatní obsah `settings.json` (například `permissions`) nech.

   Stav **plugin**: když v `settings.json` je `enabledPlugins` s `workflow@agentic-workflow` nebo `extraKnownMarketplaces` s `agentic-workflow`, navrhni je odebrat. Projekt plugin k běhu nepotřebuje.
3. Do `.claude/workflow.json` (když existuje) doplň `"workflowRepo": "<owner>/<repo>"` podle `repository` v `${CLAUDE_PLUGIN_ROOT}/.claude-plugin/plugin.json`. U nového projektu ho zapíše setup.

## 4. Pokračování
- **nový** a **stará kopie**: přečti `.claude/skills/setup-workflow/SKILL.md` v projektu a pokračuj podle něj s argumentem `$ARGUMENTS`, jako by ho uživatel spustil. Commit pluginu pro `.claude/workflow-sync-point` zjistíš přes `bash "${CLAUDE_PLUGIN_ROOT}/bootstrap/install-workflow/plugin-version.sh"`.
- **plugin**: `.claude/workflow-sync-point` neměň. Řekni uživateli, ať začne nové sezení a spustí `/update-workflow`: převede šablony od sync pointu a zkopírované soubory workflow už bude mít aktuální.

Na konci řekni, že skills a agent workflow se načtou v novém sezení. Při instalaci do gitu řekni, že `.claude/` patří do gitu, aby workflow měl každý, kdo repo naklonuje. Při lokální instalaci řekni, že workflow je jen na tomto počítači, a vypiš, co se změnilo v `.gitignore` a co bylo vyřazeno z gitu (změny `.gitignore` a vyřazení commitne uživatel sám).