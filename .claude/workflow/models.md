# Volba modelu podle úkolu

Platí pro všechny skills a agenty workflow. Model ve frontmatteru je doporučený výchozí. Skutečný model volíš podle konkrétního úkolu, ne podle názvu skillu.

## Postup
1. Když je v `.claude/workflow.json` klíč `model.<název skillu nebo agenta>`, zvolil ho uživatel. Drž se ho a zbytek postupu pro tenhle skill nebo agenta přeskoč.
2. Nejdřív zjisti, o co jde (přečti zadání a podklady), a teprve pak odhadni náročnost podle tabulky. Rozhoduje náročnost, ne počet souborů. Když si nejsi jistý a chyba by byla drahá, vyber silnější model.
3. Když zvolený model odpovídá tomu, na kterém běžíš, pracuj sám. Svůj model za běhu nezměníš, jiný model znamená předat práci subagentovi s parametrem `model` (má přednost před frontmatterem agenta).
4. Předej jen tu část, která jiný model potřebuje. Na slabší model předávej jen větší kus práce, malý udělej sám: subagent začíná bez kontextu a předání stojí víc, než ušetří.
5. Když se odchýlíš od doporučeného modelu, řekni jednou větou volbu a důvod.
6. Když práce na zvoleném modelu opakovaně selže, předej ji jednou o stupeň silnějšímu. Když nepomůže, řekni to uživateli.

## Modely
- `haiku`: hledání, výpisy, přepis a kopírování podle jasného předpisu.
- `sonnet`: běžný kód, testy, texty, práce podle hotového návrhu nebo vzoru.
- `opus`: návrh, kritika, nejasná příčina, bezpečnost, peníze, nevratné změny, protichůdné podklady.

Názvy `haiku`, `sonnet` a `opus` jsou zkratky rodin. Claude Code je převede na nejnovější model rodiny, takže nová verze se použije sama a workflow se kvůli ní nemění. Pevnou verzi nastaví jen plné ID modelu (`claude-...`) v klíči `model.<název>` v `.claude/workflow.json`. Rodina bez zkratky jde zadat jen plným ID.

## Skills
| Skill | Doporučený | Silnější, když | Slabší na |
|---|---|---|---|
| `add-skills` | sonnet | Opus: bezpečnostní kontrola našla podezřelý obsah nebo skill obsahuje skripty, kterým nejde snadno rozumět | - |
| `check-architecture` | opus | - | Haiku: vyhledání faktů a odkazů v mnoha souborech. Sonnet: přesun textů po schválení plánu |
| `create-agent` | sonnet | Opus: agent rozhoduje o bezpečnosti, datech nebo architektuře | - |
| `create-skill` | sonnet | Opus: skill dělá nevratné akce nebo postup má mnoho větví | - |
| `design` | opus | - | Haiku nebo Sonnet: průzkum kódu a dokumentace |
| `explain` | sonnet | Opus: souběh, algoritmus, tok přes víc modulů nebo chyba s nejasnou příčinou | Haiku: hledání ve velkém kódu |
| `implement` | sonnet | Opus: souběh, transakce, složité stavy, bezpečnost, oprávnění, platby, nevratná migrace dat, vlastní algoritmus, zásah do víc propojených částí, nejasná příčina chyby | Haiku: hledání a dlouhé výstupy testů |
| `inspiration` | sonnet | Opus: odvození principů z mnoha inspirací | - |
| `interactions` | sonnet | Opus: gesta, navazující animace, optimistické změny s vracením stavu, problém s výkonem | Haiku: soupis ovládacích prvků ve velké aplikaci |
| `readme` | sonnet | Opus: projekt o víc modulech, jehož architekturu docs nepopisují | Haiku: sběr faktů z kódu |
| `setup-workflow` | opus | - | Haiku nebo Sonnet: průzkum existujícího kódu. Sonnet: převod staré dokumentace podle jasného předpisu |
| `sync-notion` | haiku | Sonnet: zakládání databáze, databáze s jinými vlastnostmi, nejednoznačné párování úkolů | - |
| `update-workflow` | sonnet | Opus: soubor má velké vlastní úpravy projektu, které kolidují s novou verzí, nebo převod mění význam dokumentace | - |
| `visual-design` | opus | - | Sonnet: stavba obrazovek podle schváleného směru a tokenů |

## Agenti
Model volí ten, kdo agenta spouští, parametrem `model`.

| Agent | Doporučený | Jinak |
|---|---|---|
| `design-critic` | opus | Sonnet: malý návrh v jednom modulu bez změny rozhraní, dat a bezpečnosti |
| `ui-critic` | sonnet | Opus: nový směr vzhledu celé aplikace nebo hodně různých obrazovek |
| ostatní a vestavění | podle frontmatteru | podle sekce Modely. Agentovi bez modelu ho zadej vždy |

## Předání subagentovi
- Použij agenta, který se na práci hodí, jinak `general-purpose`.
- Subagent konverzaci nevidí a pravidla workflow nedostane. Do promptu dej zadání a rozsah, cesty k podkladům, zjištění, která už máš, celý text kroku, který má udělat, a tvar výsledku. Když píše kód nebo dokumentaci, ať si přečte `CLAUDE.md` a `.claude/workflow/rules/core.md`.
- Otázky, schválení a rozhodnutí s uživatelem zůstávají na tobě. Subagent se na ně nesmí spolehnout: když na otázku narazí, má skončit a vrátit ji. Co čeká na schválení, nesmí zapsat.
- Nesmí commitovat ani spouštět další subagenty.
- Výsledek zkontroluj: projdi změny a sám spusť kontroly.