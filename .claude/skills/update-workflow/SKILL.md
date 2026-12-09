---
name: update-workflow
description: Aktualizuje plugin workflow a projde nové commity jeho repa od sync pointu projektu. Změny pluginu (skills, pravidla, agenti, hooky) platí samy, změny šablon převede po jednom commitu se schválením do souborů projektu. Spouští ho jen uživatel.
disable-model-invocation: true
---

Přenášíš nové verze workflow do tohoto projektu. Plugin se aktualizuje pro všechny projekty najednou, ale soubory, které projekt vyplnil (`CLAUDE.md`, `docs/`, architektura systému, `.claude/workflow.json`), se nikdy nepřepisují automaticky. O každém commitu, který se jich týká, rozhoduje uživatel.

Neměň kód projektu. Nic nezapisuj, dokud uživatel neschválí plán daného commitu.

## 1. Příprava
- Repo pluginu je v `repository` v `${CLAUDE_PLUGIN_ROOT}/.claude-plugin/plugin.json`, hlavní větev zjisti přes GitHub.
- Když je tohle repo samotné repo pluginu, řekni to uživateli a skonči.
- Přečti `.claude/workflow.json` a `.claude/workflow-sync-point`. Když `workflow.json` neexistuje, doporuč `/setup-workflow` a skonči.
- Když GitHub není dostupný (`gh` ani GitHub MCP), řekni to uživateli a skonči.

**Aktualizace pluginu.** Zeptej se, jestli aktualizovat plugin, a po souhlasu spusť `claude plugin marketplace update agentic-workflow` a pak `claude plugin update workflow@agentic-workflow` (samotná aktualizace marketplace plugin nepřeinstaluje). Řekni uživateli, ať pak spustí `/reload-plugins` nebo začne nové sezení, a až potom pokračuj, aby šablony odpovídaly nové verzi. Když plugin aktualizovat nechce, pokračuj se stávající verzí.

**Sync point.** `.claude/workflow-sync-point` obsahuje hash posledního commitu pluginu, o kterém je v projektu rozhodnuto (převzatý nebo přeskočený). Když soubor chybí nebo hash nejde najít v repu pluginu:
1. Projdi commity hlavní větve pluginu od nejnovějšího a porovnej šablony v `.claude/templates/` s tím, jak vypadá struktura souborů projektu (hlavičky a pravidla v `docs/*.md`, `docs/specs/_template.md`, sekce `CLAUDE.md`).
2. Nejstarší commit, se kterým se struktura shoduje, ukaž uživateli a po schválení ho zapiš. Když se nic neshoduje, ukaž rozdíly a zeptej se, který commit zapsat.

Cíl je verze běžícího pluginu: `bash "${CLAUDE_PLUGIN_ROOT}/.claude/scripts/plugin-version.sh"` (když nic nevypíše, hlavní větev). Najdi commity mezi sync pointem a cílem jen na první rodičovské linii: načti `gh api "repos/<owner>/<repo>/commits?sha=<cíl>&per_page=100"` (další stránky přes `&page=N`) a jdi od cíle po `parents[0]`, dokud nenarazíš na sync point. Seřaď je od nejstaršího. Commity z vedlejších větví merge commitů (například připojená historie repa, ze kterého je plugin forkem) do historie pluginu nepatří a neukazuj je. Změny merge commitu ber z `gh api repos/<owner>/<repo>/compare/<parents[0]>...<merge>`, změny ostatních commitů z `gh api repos/<owner>/<repo>/commits/<hash>`. Merge commit bez změněných souborů jen přeskoč a posuň přes něj sync point. Když sync point na první rodičovské linii není, řekni to a zeptej se, od kterého commitu pokračovat. Když nové commity nejsou, řekni, že je projekt aktuální, a skonči. Když je na GitHubu novější verze než běžící plugin, řekni to a doporuč aktualizaci pluginu.

Ukaž seznam: hash, datum, zpráva a typ:
- **plugin**: mění jen `.claude/skills/`, `.claude/agents/`, `.claude/hooks/`, `.claude/rules/`, `.claude/scripts/` nebo dokumentaci pluginu. Platí po aktualizaci pluginu sám, v projektu není co dělat.
- **projekt**: mění `.claude/templates/` nebo formát `.claude/workflow.json` či `.claude/workflow-sync-point`. Potřebuje převod souborů projektu.

## 2. Postup každého commitu typu projekt
Commity zpracovávej po jednom a v pořadí. Commity typu plugin jen shrň najednou a posuň přes ně sync point.

1. **Shrnutí.** Přečti zprávu a diff commitu. Stručně řekni, co mění a proč a jak se to má ke stavu projektu. Upozorni, když projekt dotčenou část upravil, nebo když commit staví na změně, která v projektu není. Drobné commity bez vlivu na chování (překlepy, formulace) můžeš nabídnout společně.
2. **Rozhodnutí.** Zeptej se, jestli commit převzít, nebo přeskočit. Když přeskočit, pokračuj bodem 6.
3. **Otázky.** Co z diffu a projektu neplyne a mění výsledek, dořeš s uživatelem. Úpravy projektu zachovej, pokud uživatel neřekne jinak.
4. **Plán.** Navrhni konkrétní změny souborů projektu (v monorepu ve všech modulech, u víc rep i v repu architektury, když se mění `.claude/templates/system/`). Když commit mění strukturu záznamů (například v `docs/TASKS.md`), navrhni i převod existujících záznamů. Když commit dokument ruší, převeď jen rozpracovaný obsah a hotový obsah, který už je jinde, navrhni smazat. Co nejde z existujícího obsahu odvodit, nedoplňuj, zeptej se.
5. **Schválení a zápis.** Zastav se a počkej na výslovné schválení. Dotaz ani dílčí souhlas nejsou schválení. Pak plán proveď.
6. **Posun.** Zapiš hash commitu do `.claude/workflow-sync-point` (jen hash, bez konce řádku) a řekni, co je hotové.

## 3. Závěr
Nic necommituj. Uveď převzaté a přeskočené commity, změněné soubory a aktuální sync point. Když se aktualizoval plugin, připomeň `/reload-plugins`.