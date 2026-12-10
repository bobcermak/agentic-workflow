---
name: update-workflow
description: Převezme do tohoto projektu novou verzi agentic workflow z jeho repa na GitHubu. Aktualizuje zkopírované skills, agenta, pravidla, skripty a šablony (vlastní úpravy projektu zachová a ukáže) a změny šablon převede po jednom commitu se schválením do dokumentace projektu. Jiných projektů se nedotkne. Spouští ho jen uživatel.
disable-model-invocation: true
---

Přenášíš novou verzi workflow do tohoto projektu. Workflow je zkopírované v projektu (`.claude/skills/`, `.claude/agents/`, `.claude/workflow/`), takže se mění jen tento projekt. Soubory, které projekt vyplnil (`CLAUDE.md`, `docs/`, architektura systému, `.claude/workflow.json`), se nikdy nepřepisují automaticky.

Neměň kód projektu. Nic nezapisuj, dokud uživatel neschválí plán daného kroku.

## 1. Příprava
- Přečti `.claude/workflow.json` a `.claude/workflow-sync-point`. Když `workflow.json` neexistuje, doporuč `/setup-workflow` a skonči. Když chybí `.claude/workflow/`, projekt používá workflow jako plugin: doporuč `/install-workflow` z pluginu `workflow` a skonči.
- Repo workflow je `workflowRepo` z `.claude/workflow.json`, výchozí `bobcermak/agentic-workflow`. Když klíč chybí, doplň ho do plánu v kroku 2. Hlavní větev zjisti přes GitHub.
- Když je tohle repo samotné repo workflow (`.claude-plugin/plugin.json` s názvem `workflow`), řekni to uživateli a skonči.
- Když GitHub není dostupný (`gh` ani GitHub MCP), řekni to uživateli a skonči.

Soubor z repa workflow v dané verzi načteš přes `gh api "repos/<repo>/contents/<cesta>?ref=<hash>" -H "Accept: application/vnd.github.raw"`, seznam souborů přes `gh api "repos/<repo>/git/trees/<hash>?recursive=1"`. Konce řádků při porovnání ignoruj.

**Cíl** je poslední commit hlavní větve repa workflow.

**Sync point.** `.claude/workflow-sync-point` obsahuje hash posledního commitu repa workflow, o kterém je v projektu rozhodnuto (převzatý nebo přeskočený). Když soubor chybí nebo hash nejde v repu najít:
1. Projdi commity hlavní větve od nejnovějšího a porovnej šablony (`.claude/workflow/templates/`, ve starších commitech `.claude/templates/`) s tím, jak vypadá struktura souborů projektu (hlavičky a pravidla v `docs/*.md`, `docs/specs/_template.md`, sekce `CLAUDE.md`).
2. Nejstarší commit, se kterým se struktura shoduje, ukaž uživateli a po schválení ho zapiš. Když se nic neshoduje, ukaž rozdíly a zeptej se, který commit zapsat.

Najdi commity mezi sync pointem a cílem jen na první rodičovské linii: načti `gh api "repos/<repo>/commits?sha=<cíl>&per_page=100"` (další stránky přes `&page=N`) a jdi od cíle po `parents[0]`, dokud nenarazíš na sync point. Seřaď je od nejstaršího. Commity z vedlejších větví merge commitů do historie nepatří a neukazuj je. Změny merge commitu ber z `gh api repos/<repo>/compare/<parents[0]>...<merge>`, změny ostatních commitů z `gh api repos/<repo>/commits/<hash>`. Když sync point na první rodičovské linii není, řekni to a zeptej se, od kterého commitu pokračovat. Když nové commity nejsou, řekni, že je projekt aktuální, a skonči.

Ukaž seznam: hash, datum, zpráva a typ:
- **workflow**: mění `.claude/skills/`, `.claude/agents/` nebo `.claude/workflow/` (ve starších commitech `.claude/rules/`, `.claude/scripts/`, `.claude/hooks/`). Převezme se v kroku 2 najednou.
- **projekt**: mění šablony nebo formát `.claude/workflow.json`, `.claude/workflow-sync-point` či hooku v `.claude/settings.json`. Potřebuje převod souborů projektu v kroku 3. Commit může mít oba typy.
- **ostatní**: mění jen instalátor (`bootstrap/`, `.claude-plugin/`) nebo dokumentaci repa. V projektu není co dělat.

## 2. Soubory workflow
Porovnej soubory workflow ve třech verzích: v projektu, v sync pointu a v cíli. Soubory workflow jsou všechny soubory pod `.claude/skills/`, `.claude/agents/` a `.claude/workflow/`, které jsou v repu workflow v sync pointu nebo v cíli. Ostatní soubory v těchto složkách (například skills třetích stran ze `skills-lock.json`) nejsou workflow a nesahej na ně.

Každý soubor zařaď:
- **aktuální**: v projektu je stejný jako v cíli. Nic.
- **aktualizovat**: v projektu je stejný jako v sync pointu. Přepíše se cílovou verzí.
- **nový**: v sync pointu není, v cíli je. Přidá se.
- **odstraněný**: v cíli není a v projektu je stejný jako v sync pointu. Smaže se.
- **upravený projektem**: v projektu se liší od sync pointu i od cíle (nebo sync point neznáš). Ukaž, co změnil projekt a co mění nová verze, a navrhni sloučení, které zachová úpravu projektu. Rozhodne uživatel.
- **projekt ho smazal**: v sync pointu byl, v projektu není. Ve výchozím stavu ho nevracej, jen se zeptej.

Ukaž přehled po skupinách (u aktualizovaných stačí seznam se shrnutím změn podle zpráv commitů) a počkej na výslovné schválení. Pak zapiš.

## 3. Postup každého commitu typu projekt
Commity zpracovávej po jednom a v pořadí.

1. **Shrnutí.** Přečti zprávu a diff commitu. Stručně řekni, co mění a proč a jak se to má ke stavu projektu. Upozorni, když projekt dotčenou část upravil, nebo když commit staví na změně, která v projektu není. Drobné commity bez vlivu na chování (překlepy, formulace) můžeš nabídnout společně.
2. **Rozhodnutí.** Zeptej se, jestli commit převzít, nebo přeskočit. Když přeskočit, pokračuj dalším commitem.
3. **Otázky.** Co z diffu a projektu neplyne a mění výsledek, dořeš s uživatelem. Úpravy projektu zachovej, pokud uživatel neřekne jinak.
4. **Plán.** Navrhni konkrétní změny souborů projektu (v monorepu ve všech modulech, u víc rep i v repu architektury, když se mění šablony `system/`). Když commit mění strukturu záznamů (například v `docs/TASKS.md`), navrhni i převod existujících záznamů. Když commit dokument ruší, převeď jen rozpracovaný obsah a hotový obsah, který už je jinde, navrhni smazat. Co nejde z existujícího obsahu odvodit, nedoplňuj, zeptej se.
5. **Schválení a zápis.** Zastav se a počkej na výslovné schválení. Dotaz ani dílčí souhlas nejsou schválení. Pak plán proveď.

Commity typu workflow a ostatní jen shrň najednou.

## 4. Posun a závěr
Po kroku 2 a po každém zpracovaném commitu typu projekt zapiš do `.claude/workflow-sync-point` hash posledního commitu, o kterém je rozhodnuto (jen hash, bez konce řádku). Commity typu workflow a ostatní rozhodne krok 2, commit typu projekt až krok 3, takže sync point se nikdy neposune přes nezpracovaný commit typu projekt. Když uživatel skončí v půlce, sync point ukazuje na poslední rozhodnutý commit a příští spuštění pokračuje od něj. Soubory workflow, které už jsou v cílové verzi, pozná jako aktuální.

Nic necommituj. Uveď aktualizované soubory workflow, převzaté a přeskočené commity, změněné soubory projektu a aktuální sync point. Řekni, že nové skills, agent a pravidla se načtou v novém sezení.