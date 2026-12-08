---
name: update
description: Aktualizuje plugin workflow a projde nové commity jeho repa od sync pointu projektu. Změny pluginu (skills, pravidla, agenti, hooky) platí samy, změny šablon převede po jednom commitu se schválením do souborů projektu. Spouští ho jen uživatel.
disable-model-invocation: true
---

Přenášíš nové verze workflow do tohoto projektu. Plugin se aktualizuje pro všechny projekty najednou, ale soubory, které projekt vyplnil (`CLAUDE.md`, `docs/`, architektura systému, `.claude/workflow.json`), se nikdy nepřepisují automaticky. O každém commitu, který se jich týká, rozhoduje uživatel.

Neměň kód projektu. Nic nezapisuj, dokud uživatel neschválí plán daného commitu.

## 1. Příprava
- Repo pluginu je v `repository` v `${CLAUDE_PLUGIN_ROOT}/.claude-plugin/plugin.json`, hlavní větev zjisti přes GitHub.
- Když je tohle repo samotné repo pluginu, řekni to uživateli a skonči.
- Přečti `.claude/workflow.json`. Když neexistuje, doporuč `/workflow:setup` a skonči.
- Když GitHub není dostupný (`gh` ani GitHub MCP), řekni to uživateli a skonči.

**Aktualizace pluginu.** Zeptej se, jestli aktualizovat plugin, a po souhlasu spusť `claude plugin marketplace update agentic-workflow`. Řekni uživateli, ať pak spustí `/reload-plugins` nebo začne nové sezení. Když plugin aktualizovat nechce, pokračuj s tím, že nové skills a pravidla zatím neplatí.

**Sync point.** `syncPoint` v `.claude/workflow.json` je hash posledního commitu pluginu, o kterém je v projektu rozhodnuto (převzatý nebo přeskočený). Když chybí:
1. Projdi commity hlavní větve pluginu od nejnovějšího a porovnej šablony v `templates/` s tím, jak vypadá struktura souborů projektu (hlavičky a pravidla v `docs/*.md`, `docs/specs/_template.md`, sekce `CLAUDE.md`).
2. Nejstarší commit, se kterým se struktura shoduje, ukaž uživateli a po schválení ho zapiš. Když se nic neshoduje, ukaž rozdíly a zeptej se, který commit zapsat.

Najdi commity novější než sync point (`gh api repos/<owner>/<repo>/compare/<syncPoint>...<větev>`) a seřaď je od nejstaršího. Když sync point v historii není, řekni to a zeptej se, od kterého commitu pokračovat. Když nové commity nejsou, řekni, že je projekt aktuální, a skonči.

Ukaž seznam: hash, datum, zpráva a typ:
- **plugin**: mění jen `skills/`, `agents/`, `hooks/`, `rules/`, `scripts/` nebo dokumentaci pluginu. Platí po aktualizaci pluginu sám, v projektu není co dělat.
- **projekt**: mění `templates/` nebo formát `.claude/workflow.json`. Potřebuje převod souborů projektu.

## 2. Postup každého commitu typu projekt
Commity zpracovávej po jednom a v pořadí. Commity typu plugin jen shrň najednou a posuň přes ně sync point.

1. **Shrnutí.** Přečti zprávu a diff commitu. Stručně řekni, co mění a proč a jak se to má ke stavu projektu. Upozorni, když projekt dotčenou část upravil, nebo když commit staví na změně, která v projektu není. Drobné commity bez vlivu na chování (překlepy, formulace) můžeš nabídnout společně.
2. **Rozhodnutí.** Zeptej se, jestli commit převzít, nebo přeskočit. Když přeskočit, pokračuj bodem 6.
3. **Otázky.** Co z diffu a projektu neplyne a mění výsledek, dořeš s uživatelem. Úpravy projektu zachovej, pokud uživatel neřekne jinak.
4. **Plán.** Navrhni konkrétní změny souborů projektu (v monorepu ve všech modulech, u víc rep i v repu architektury, když se mění `templates/system/`). Když commit mění strukturu záznamů (například v `docs/TASKS.md`), navrhni i převod existujících záznamů. Když commit dokument ruší, převeď jen rozpracovaný obsah a hotový obsah, který už je jinde, navrhni smazat. Co nejde z existujícího obsahu odvodit, nedoplňuj, zeptej se.
5. **Schválení a zápis.** Zastav se a počkej na výslovné schválení. Dotaz ani dílčí souhlas nejsou schválení. Pak plán proveď.
6. **Posun.** Zapiš hash commitu do `syncPoint` v `.claude/workflow.json` a řekni, co je hotové.

## 3. Závěr
Nic necommituj. Uveď převzaté a přeskočené commity, změněné soubory a aktuální sync point. Když se aktualizoval plugin, připomeň `/reload-plugins`.
