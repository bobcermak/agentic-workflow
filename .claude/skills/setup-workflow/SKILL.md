---
name: setup-workflow
description: Nastaví agentic workflow v novém nebo existujícím repu bez kopírování workflow do projektu. Zvolí režim (jeden projekt, monorepo, víc rep), založí docs a config, převede starou zkopírovanou verzi a po krocích se schválením vyplní CLAUDE.md, požadavky, architekturu se specy a skills podle stacku. Spouští ho jen uživatel.
disable-model-invocation: true
argument-hint: [název projektu]
---

Nastavuješ workflow pro: $ARGUMENTS

Šablony jsou v `${CLAUDE_PLUGIN_ROOT}/.claude/templates/` (`project/` pro projekt nebo modul, `system/` pro architekturu systému). Neměň kód projektu. Nic nezapisuj, dokud uživatel neschválí návrh daného kroku. Otázky klaď po menších skupinách, ke každé řekni, co doporučuješ a proč, a nevymýšlej si odpovědi. Když je dostupný nástroj pro otázky s možnostmi, použij ho.

## 1. Průzkum
Zjisti a uživateli stručně ukaž:
- jestli existuje `.claude/workflow.json` (workflow už je nastavené, pokračuj krokem 5 a doplň jen to, co chybí),
- jestli je v repu **stará zkopírovaná verze**: poznáš ji podle `.claude/workflow-sync-point` nebo `.claude/hooks/architecture-status.sh`; pak k ní patří i zkopírované `.claude/skills/{setup-workflow,design,implement,update-workflow,check-architecture}` a `.claude/agents/design-critic.md`,
- jestli je v repu kód a jaký stack (`bash "${CLAUDE_PLUGIN_ROOT}/.claude/scripts/detect-stack.sh" "<kořen repa>"`),
- stav `CLAUDE.md`, `README.md` a `docs/`: šablona (obsahuje `workflow:setup-pending` nebo placeholdery `<...>`), vyplněné, nebo chybí,
- jestli vedle repa (`../`) leží repo architektury (složka s `modules/` a `DECISIONS.md`).

## 2. Režim
Zeptej se na režim a doporuč podle průzkumu (štítek `hint:monorepo`, složky `apps/`, `packages/`, `services/`, sousední repo architektury):
- **single (jeden projekt)**: vše v jednom repu, bez architektury systému. Nejjednodušší.
- **monorepo**: víc modulů v jednom repu. Každý modul má ve své složce vlastní `CLAUDE.md` a `docs/`, co je mezi nimi, je ve složce architektury (výchozí `docs/system`).
- **multirepo (víc rep)**: každý modul je samostatné repo, co je mezi nimi, je v samostatném repu architektury.

Podle režimu zjisti:
- monorepo: seznam modulů a jejich složky, složka architektury,
- multirepo: repo architektury (`owner/název`), větev (výchozí `main`), cesta k lokálnímu klonu (výchozí `../<název>`), název tohoto modulu. Když repo architektury ještě neexistuje, nabídni ho založit lokálně ze `templates/system/` (vytvoření repa na GitHubu jen na výslovnou žádost).

Dále zjisti jazyk dokumentace a kódu (výchozí: dokumentace česky, kód anglicky), délku sprintu (výchozí 14 dní), začátek a cíl prvního sprintu.

**Notion.** Nejdřív se zeptej, jestli chce uživatel zrcadlit úkoly do Notionu. Když ne, Notion úplně přeskoč: nepřipojuj ho, nic v něm nezakládej, klíč `notionTasksDatabase` do configu nedávej a řekni, že ho jde doplnit později skillem `/sync-notion`. Když ano:
- Zjisti, jestli jsou dostupné nástroje Notion MCP. Když ne, zkus server znovu připojit a jinak nabídni připojení podle skillu `workflow:sync-notion` (krok 2).
- Zeptej se, jestli má databázi úkolů vytvořit, nebo použít existující. U monorepa a víc rep doporuč jednu společnou s vlastností `Modul`. Novou databázi zakládej jen po výslovném souhlasu a na stránce, kterou uživatel vybere.
- Když se Notion připojit nepodaří, pokračuj bez něj a řekni, že ho jde doplnit později skillem `/sync-notion`.

## 3. Kostra
Navrhni, co se vytvoří, a po schválení to vytvoř. Existující soubory nepřepisuj, jen doplň, co chybí.
- `.claude/workflow.json` (plochý JSON, jen řetězce):
  ```json
  {
    "mode": "single | monorepo | multirepo",
    "name": "<název projektu nebo modulu>",
    "docsLanguage": "<jazyk>",
    "systemDocs": "<jen monorepo, výchozí docs/system>",
    "architectureRepo": "<jen multirepo, owner/název>",
    "architectureBranch": "<jen multirepo, výchozí main>",
    "architecturePath": "<jen multirepo, relativní cesta ke klonu>",
    "sprintDays": "<délka sprintu ve dnech, výchozí 14>",
    "notionTasksDatabase": "<ID nebo URL databáze úkolů v Notionu, když je nastavená>"
  }
  ```
  Nepotřebné klíče vynech.
- `.claude/workflow-sync-point`: jen hash commitu pluginu, ze kterého jsou zapisované šablony, bez konce řádku. Zjisti ho přes `bash "${CLAUDE_PLUGIN_ROOT}/.claude/scripts/plugin-version.sh"`. Když skript nic nevypíše, soubor nezakládej a řekni, že ho doplní `/update-workflow`. V monorepu je jen v kořeni.
- `docs/TASKS.md` ze šablony doplň o první sprint: číslo 1, domluvené období a cíl.
- Jen když uživatel Notion chce: vytvoř databázi (jen když s vytvořením souhlasil), nebo zkontroluj existující, a po zápisu `docs/TASKS.md` spusť `workflow:sync-notion`. Bez Notionu tento bod vynech.
- Single: `templates/project/` do kořene repa (`CLAUDE.md`, `README.md`, `docs/`).
- Monorepo: `templates/project/` do složky každého modulu, `templates/system/` do složky architektury a kořenový `CLAUDE.md` jen se sekcemi `Produkt`, `Principy`, `Názvosloví`, `Jazyk` a seznamem modulů. `.claude/workflow.json` je jen v kořeni.
- Multirepo: `templates/project/` do kořene repa. Když se zakládá repo architektury, `templates/system/` do jeho klonu.
- `.claude/settings.json`: navrhni přidat doporučení pluginu pro ostatní v týmu:
  ```json
  {
    "extraKnownMarketplaces": {
      "agentic-workflow": { "source": { "source": "github", "repo": "bobcermak/agentic-workflow" } }
    },
    "enabledPlugins": { "workflow@agentic-workflow": true }
  }
  ```
  U multirepo přidej do `permissions.allow` i `Bash(git -C * pull --ff-only)`.
- Multirepo: absolutní cestu ke klonu zapiš do `.claude/settings.local.json` jako `env.ARCHITECTURE_REPO` a do `permissions.additionalDirectories`.

## 4. Převod staré verze
Jen když průzkum našel starou zkopírovanou verzi. Ukaž, co se odstraní, a po schválení to proveď:
- zkopírované skills, agenta `design-critic`, hook `architecture-status.sh` a jeho záznam v `.claude/settings.json`, řádek s `.claude/workflow-sync-point` v `.gitattributes`; všechno teď dodává plugin,
- `.claude/workflow-sync-point`: starý hash ukazuje do repa původní šablony, přepiš ho hashem z kroku 3 (převedený projekt odpovídá aktuálním šablonám),
- z `CLAUDE.md` sdílené sekce, které teď dodávají pravidla pluginu (`Architektura systému`, `Dokumentace modulu`, `Změna rozhodnutí`, `Návrh a implementace`, `Git`),
- obsah specifický pro produkt (`Produkt`, `Principy`, `Názvosloví`, `Jazyk`) v `CLAUDE.md` zachovej v sekcích podle `templates/project/CLAUDE.md`,
- vlastní úpravy, které modul ve zkopírovaných skills udělal a které plugin nemá, ukaž uživateli a zeptej se, jestli je přenést do `CLAUDE.md` projektu.

`docs/` s obsahem modulu se nemění, jen `docs/TASKS.md` navrhni převést na sprinty: existující úkoly rozděl s uživatelem do sprintů nebo backlogu a ověř, že ID jdou bez mezer. Mezery v existující řadě nepřečíslovávej, jen je uživateli ukaž; nová ID pokračují od nejvyššího. Odhadni režim (stará verze = multirepo, repo architektury podle textu v `CLAUDE.md`).

## 5. Výběr obsahu
Ukaž stav souborů a zeptej se, co vyplnit: `CLAUDE.md`, `docs/REQUIREMENTS.md`, `docs/ARCHITECTURE.md` se specy, skills, nebo víc z nich. Pořadí je pevné: `CLAUDE.md`, `docs/REQUIREMENTS.md` (volitelný), `docs/ARCHITECTURE.md`, skills. Krok nejde udělat, dokud není hotový předchozí povinný krok. V monorepu postupuj po modulech.

Každý krok: **otázky** (co plyne z kódu nebo dokumentace, jen ověř) → **návrh** konkrétního obsahu (u vyplněného souboru navrhni konkrétní změny a zachovej, co platí) → **doptání** → **schválení** (zastav se, dotaz ani dílčí souhlas nejsou schválení) → **zápis**.

### CLAUDE.md
Zjisti: účel a co do projektu nepatří, produkt, principy platné pro celý projekt, kde a na čem běží, stack a příkazy pro testy, typy, lint a formát, klíčová rozhodnutí, pojmy, hlavní rizika (konkrétní situace, kde může projekt selhat).

Navrhni `CLAUDE.md` podle `templates/project/CLAUDE.md` bez řádku `workflow:setup-pending`, vyplněný `README.md` a příkazy ze sekce `Příkazy` do `permissions.allow` v `.claude/settings.json`.

### REQUIREMENTS.md
Zjisti klíčové chování z pohledu uživatelů, provozu a jiných modulů, měřitelné nefunkční požadavky, co je mimo rozsah a na jakých předpokladech požadavky stojí. Navrhni jen klíčové chování podle pravidel v `docs/REQUIREMENTS.md`. Po schválení dostanou požadavky, které kód už splňuje, stav `platí`, ostatní `schváleno`.

### ARCHITECTURE.md
Zjisti hlavní části a toky (kde jsou v kódu a data, která si předávají), jak funguje každá část (kroky, data, stavy, chyby a výpadky), co se nastavuje pro konkrétní nasazení, a v režimech monorepo a multirepo co modul poskytuje a používá a co se stane, když vypadne.

Navrhni:
- `docs/ARCHITECTURE.md`: krátký přehled s diagramem a tabulku speců, nejasnosti do `Otevřené otázky`,
- specy v `docs/specs/` podle `_template.md` pro každou část, funkci nebo tok, který stojí za vlastní popis; specy se nesmí překrývat,
- monorepo a multirepo: stránku `modules/<modul>.md` v architektuře systému podle `modules/_template.md`, všechna rozhraní ve stavu `návrh`, a řádek v tabulce v jejím `README.md`. Co modul potřebuje od rozhraní jiného modulu, navrhni do `Otevřené otázky` na jeho stránce.

Před schválením nech návrh zkontrolovat agentem `workflow:design-critic`. Prompt musí obsahovat celý návrh. Jednoznačné nálezy zapracuj, o těch, které mění rozhodnutí nebo rozsah, rozhodne uživatel. Shrň změny po kritice.

### Skills
Spusť skill `workflow:add-skills`.

## 6. Závěr
Uveď změněné soubory (u multirepo zvlášť v repu architektury), co zůstalo otevřené a jak dál:
- změny chování navrhuješ příkazem `/design <téma>`, schválený úkol implementuješ v novém chatu příkazem `/implement T-xxx`,
- `/update-workflow` přenese nové verze šablon do projektu,
- `/readme` vytvoří profesionální README s mockupy,
- `/sync-notion` dorovná úkoly v Notionu (běží i samo po každé změně úkolů),
- `/check-architecture` hlídá, že fakta mezi moduly jsou na správném místě (monorepo, multirepo).

Připomeň commit; u multirepo nejdřív repo architektury, pak modul.