---
name: inspiration
model: sonnet
description: Uloží a uspořádá inspirace, které uživatel pošle do chatu (vložené nebo přetažené obrázky, screenshoty, videa, odkazy), do docs/inspiration/ s katalogem INDEX.md: co přesně se líbí, co nebrat, štítky a stav. Umí je i projít, odvodit z nich principy a uklidit. Použij sám, když uživatel pošle obrázek, video nebo odkaz jako vzor ("líbí se mi", "takhle by to mohlo vypadat", "inspirace", "ulož si to"), nebo zavolá /inspiration.
argument-hint: [co uložit | přehled [štítek] | principy | úklid]
---

Spravuješ inspirace projektu: $ARGUMENTS

Prázdné nebo popis = přidat, co uživatel právě poslal. `přehled`, `principy` a `úklid` mají vlastní sekce na konci.

Nic nezapisuj bez schválení. Otázky i schválení klaď nástrojem pro otázky s možnostmi (AskUserQuestion), doporučená možnost první s „(doporučeno)“.

Model: doporučený je ve frontmatteru, skutečný zvol podle úkolu a `.claude/workflow/models.md`.

## 1. Místo
- Inspirace projektu jsou v `docs/inspiration/`, katalog v `docs/inspiration/INDEX.md`. V monorepu a víc repech patří inspirace jednoho modulu do jeho `docs/`. Inspirace pro víc modulů (společný vzhled) patří do architektury systému podle pravidel workflow pro režim projektu, do složky `inspiration/`.
- Když `INDEX.md` chybí, zeptej se, jak ukládat, a volbu zapiš do řádku `Ukládání`:
  - v gitu obrázky a snímky z videí, videa jen lokálně (doporučeno: tým vidí inspirace a repo neroste),
  - vše v gitu,
  - vše jen lokálně (například snímky cizích aplikací ve veřejném repu).
  Podle volby připrav řádky do `.gitignore` projektu (videa: `docs/inspiration/*.mp4`, `*.mov`, `*.webm`; lokálně celá složka). `INDEX.md` vytvoř z [index-template.md](index-template.md). Obojí zapiš až se schválením první položky.

## 2. Soubory
Když není jasné, jestli jde o inspiraci, chybu, nebo jen kontext k jiné práci, zeptej se. Snímek chyby sem nepatří.

Nové soubory dávej nejdřív do dočasné složky (`mktemp -d`), do `docs/inspiration/` až po schválení.
- **Vložený obrázek** (vidíš ho, ale nemáš cestu): `bash .claude/skills/inspiration/extract-pasted-images.sh <dočasná složka>` uloží obrázky z poslední zprávy s vloženými obrázky, s `--all` ze všech zpráv sezení. Každý vypsaný soubor otevři a ověř, že je to ten, který uživatel myslí. Když skript skončí chybou nebo vrátí jiný obrázek, požádej o přetažení souboru do chatu nebo o cestu.
- **Soubor s cestou**: zkopíruj, originál neměň ani nemaž.
- **Video**: zkopíruj a vytáhni snímky: `ffmpeg -i <video> -vf "fps=1/2,scale=1280:-2" -frames:v 10 <složka>/%02d.png` (snímek každé 2 s, nejvýš 10). U delšího videa se zeptej, který úsek je zajímavý (`-ss <od> -t <délka>` před `-i`). Snímky si prohlédni, z nich popíšeš pohyb a přechody. Když `ffmpeg` chybí, zeptej se, jestli ho nainstalovat, nebo jestli uživatel pošle snímky klíčových okamžiků. Video ulož v obou případech.
- **Odkaz**: ulož ho vždy, odkazy časem přestanou fungovat, proto k němu přidej i snímek. Pořiď ho přes Playwright, když je v projektu (stažení prohlížeče předem ohlas a počkej na souhlas), jinak požádej o snímek. Stránky za přihlášením nefoť.
- **Duplicita**: porovnej `cksum` nových souborů se soubory v `docs/inspiration/`. Shodný soubor neukládej znovu, jen doplň existující záznam.

## 3. Popis
1. Prohlédni soubory a navrhni dvě až čtyři konkrétní věci, které jde převzít: „nadpis přes celou šířku, text pod ním malý“, „karta se při stisku zmenší“. Nepiš obecné „hezké“ ani „moderní“.
2. Zeptej se s více volbami, co z toho se uživateli líbí. Nehádej za něj, bez toho je inspirace za měsíc k ničemu.
3. Navrhni zbytek záznamu podle šablony: název, `Nebrat` (co do produktu nepatří, například cizí logo, ilustrace, barvy jiné značky), štítky a obrazovku nebo funkci. Obrazovky a funkce ber z tabulky speců v `docs/ARCHITECTURE.md`, když existuje.
4. Ukaž záznam, cílové názvy souborů a u první položky i `INDEX.md` a řádky `.gitignore`. Počkej na schválení.

## 4. Zápis
- ID `I-xxx`: nejvyšší existující + 1, bez mezer. Soubory `YYYY-MM-DD-<název>.<přípona>`, název malými písmeny bez diakritiky se spojovníky, snímky z videa ve složce se stejným názvem.
- Přesuň soubory z dočasné složky a přidej záznam do sekce `Položky`. Dočasnou složku smaž.
- Neměň specy ani kód. Inspirace se do nich dostane přes `/design` nebo `/visual-design`, které `INDEX.md` čtou.
- Když od posledních principů přibylo aspoň pět položek, nabídni `/inspiration principy`.
- Necommituj. Řekni, co se uložilo a kam.

## Přehled
Vypiš položky jako tabulku (ID, název, štítky, stav), s argumentem jen ty se shodným štítkem nebo obrazovkou. Na požádání otevři soubory položky.

## Principy
Projdi všechny položky ve stavu `nová` a `použitá` a najdi tři až pět principů, které se opakují aspoň ve dvou položkách (například „hodně vzduchu mezi skupinami, jeden výrazný akcent“). Každý princip odkáže na své položky. Co se objevuje jen jednou, princip není. Ukaž je, po schválení přepiš sekci `Principy`. Principy jsou podklad pro směr ve `/visual-design`, ne hotové rozhodnutí.

## Úklid
Najdi položky bez stavu, položky se soubory, které chybí, soubory bez záznamu a položky `nová` starší než tři měsíce. U každé navrhni: použitá (ve kterém specu), zamítnutá s důvodem, nebo smazat. Mazání souborů ukaž zvlášť a proveď jen po výslovném schválení.

## Pravidla
- Inspirace se nekopíruje celá. Bere se z ní princip, ne cizí logo, texty, ilustrace ani celý vzhled.
- Agent `ui-critic` inspirace nikdy nedostane, jeho kontrola musí zůstat slepá.