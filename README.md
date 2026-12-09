<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset=".github/readme/banner-dark.svg">
  <img src=".github/readme/banner-light.svg" width="900" alt="Agentic workflow: spec-driven workflow pro Claude Code">
</picture>

**Spec-driven workflow pro Claude Code, který si nainstaluješ jednou a použiješ v jakémkoli repu.**

Požadavky, specy, návrh s kritikou, implementace po úkolech a architektura mezi moduly.<br>
Pro jeden projekt, monorepo i systém z mnoha rep. Bez kopírování čehokoli do projektu.

[![Claude Code plugin](https://img.shields.io/badge/Claude_Code-plugin-D97757?logo=claude&logoColor=white)](https://code.claude.com/docs/en/plugins)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE.txt)
[![Režimy](https://img.shields.io/badge/režimy-single%20·%20monorepo%20·%20multirepo-6f42c1)](#-tři-režimy)
[![Dokumentace](https://img.shields.io/badge/jazyk-čeština-11457E)](#)

[Instalace](#-instalace-a-setup) •
[Jak se s tím pracuje](#-jak-se-s-tím-pracuje) •
[Všechny skills](#-všechny-skills) •
[Frontend](#-frontend-tlačítka-která-odpovídají) •
[Režimy](#-tři-režimy)

</div>

---

## ⚡ Instalace a setup

**1. Stažení pluginu** (jednou na počítači). Vlož do Claude Code:

```text
/plugin marketplace add bobcermak/agentic-workflow
/plugin install workflow@agentic-workflow
```

Pak restartuj Claude Code.

**2. Setup projektu** (jednou na repo). Otevři Claude Code ve složce projektu a vlož:

```text
/setup-workflow název-projektu
```

**3. Práce.** Napiš `/design chci přidat export do CSV`. Agent s tebou projde návrh a zapíše úkoly do sprintu i do Notionu. Pak otevři nový chat a napiš `/implement T-xxx`.

> [!TIP]
> Aktualizace workflow v projektu: `/update-workflow`. Z terminálu jde plugin nainstalovat i takhle: `claude plugin marketplace add bobcermak/agentic-workflow && claude plugin install workflow@agentic-workflow`.

---

## ✨ Co to umí

| | |
|---|---|
| 🔌 **Plugin, ne kopie** | Skills, agenti, hook a pravidla žijí v pluginu. Do projektu se zapíše jen jeho dokumentace a malý config. |
| 🧱 **Tři režimy** | Jeden projekt, monorepo s víc moduly, nebo víc rep se samostatným repem architektury. |
| 🤖 **Návrh a implementace pod kontrolou** | `/design` a `/implement` spouštíš jen ty. Po návrhu agent doporučí nový chat, takže implementace začne s čistým kontextem jen z `docs/`. Před každým zápisem čeká na tvoje schválení. |
| 🎛️ **Tlačítka, která odpovídají** | Projekty s UI dostanou výchozí pravidla pro frontend a `/interactions` vylepší tlačítka aplikace 14 vzory interakce. |
| 🧠 **Skills podle stacku** | Setup pozná, jestli děláš frontend, backend, mobil nebo databázi, a nabídne oficiální skills výrobců. Backendový projekt nedostane frontendové skills. |
| 🛡️ **Bezpečné skills** | Jen oficiální repozitáře výrobců, instalace jen po souhlasu a po ní kontrola každého souboru na prompt injection. |
| 🖼️ **README jako z produktové stránky** | `/readme` vytvoří banner, badge, screenshoty aplikace v rámu prohlížeče a telefonu a diagram architektury. |
| 🏃 **Sprinty a Notion** | Úkoly jdou postupně bez mezer v číslech a jsou rozdělené do sprintů. Každá změna se sama zrcadlí do Notion databáze. |
| 🧑‍🏫 **Vysvětlí cokoliv** | `/explain` vysvětlí kód, spec, rozhodnutí nebo chybu lidsky, krok po kroku a nakreslené přímo v chatu. |
| 🔀 **Převod pro jiného agenta** | `/port-workflow` převede celé workflow pro Codex, Cursor, Gemini CLI, Copilot nebo Windsurf. |
| 🔄 **Aktualizace se sync pointem** | Plugin se aktualizuje jedním příkazem, změny šablon převede `/update-workflow` commit po commitu. |

## 🔁 Jak se s tím pracuje

```mermaid
flowchart LR
    A([💬 /design chci přidat X]) --> R[📋 požadavky<br/>a kritéria]
    R --> S[📐 návrh<br/>ve specech]
    S --> C{🔍 design-critic}
    C --> OK{✅ schváleno?}
    OK -- ne --> S
    OK -- ano --> T[🗂️ úkol T-xxx<br/>ve sprintu + Notion]
    T --> NC([🆕 nový chat]) --> I[/implement T-xxx]
    I --> TE[🧪 test, který selže]
    TE --> K[⚙️ kód]
    K --> CR[🔎 code review]
    CR --> DOC[📝 návrh → platný text]
    DOC --> CM([💾 commit dělá člověk])
```

Proč nový chat: návrh zabere hodně kontextu. Implementace v čistém chatu vychází jen z toho, co je zapsané v `docs/`, takže hned ukáže, když návrh něco důležitého neříká.

| Skill | Kdy | Spouští |
|---|---|---|
| `/setup-workflow` | nastavení nového nebo existujícího repa, převod staré zkopírované verze | jen ty |
| `/design` | nová funkce nebo změna chování | jen ty |
| `/implement` | implementace schváleného úkolu, jeden úkol v novém chatu | jen ty |
| `/interactions` | tlačítka, která odpovídají na každý dotyk: 14 vzorů jako komponenty | agent sám, nebo ty |
| `/readme` | profesionální README s bannerem, badge, mockupy zařízení a diagramem | agent sám, nebo ty |
| `/sync-notion` | zrcadlení úkolů a sprintů do Notionu, připojení Notionu | agent sám, nebo ty |
| `/add-skills` | skills podle stacku nebo pro novou technologii | agent sám, nebo ty |
| `/explain` | vysvětlení čehokoli krok po kroku, s obrázkem v chatu | agent sám, nebo ty |
| `/check-architecture` | kontrola, že fakta mezi moduly jsou na správném místě | jen ty |
| `/update-workflow` | nové verze pluginu a převod šablon do projektu | jen ty |
| `/port-workflow` | převod celého workflow pro jiného agenta než Claude Code | jen ty |

„Agent sám“ znamená, že skill spustí, když to z konverzace pozná. Napíše přitom jednou větou, který skill spouští a proč. Všechny skills před každým zápisem čekají na tvoje schválení.

## 📚 Všechny skills

Každý skill rozbal: co dělá, jak ho spustit, jaké kroky projde a co nikdy neudělá.

<details>
<summary><b>🚀 <code>/setup-workflow [název]</code></b>: nastaví workflow v novém nebo existujícím repu</summary>

<br>

**Kdy:** jednou na repo. Taky když repo obsahuje starou zkopírovanou verzi workflow.

**Kroky:**
1. **Průzkum.** Zjistí, jestli workflow už je nastavené, jestli je v repu stará zkopírovaná verze, jaký je stack a v jakém stavu jsou `CLAUDE.md`, `README.md` a `docs/`.
2. **Režim.** Doporučí single, monorepo nebo multirepo. Domluví jazyk dokumentace, délku sprintu a první sprint. Zeptá se na Notion a když není připojený, pomůže ho připojit.
3. **Kostra.** Založí `.claude/workflow.json`, `.claude/workflow-sync-point`, `docs/` ze šablon a navrhne doporučení pluginu do `.claude/settings.json`, aby ho kolegové dostali nabídnutý sami.
4. **Převod staré verze.** Odstraní zkopírované skills, hook a sdílené sekce `CLAUDE.md`. Obsah specifický pro produkt a `docs/` zachová.
5. **Obsah po krocích.** S tebou vyplní `CLAUDE.md`, `docs/REQUIREMENTS.md`, `docs/ARCHITECTURE.md` se specy a skills podle stacku. U existujícího kódu jen ověřuje, co z kódu plyne.

**Nikdy:** nemění kód projektu, nepřepisuje existující soubory a nic nezapíše bez schválení daného kroku.

</details>

<details>
<summary><b>📐 <code>/design &lt;téma&gt;</code></b>: navrhne funkci nebo změnu chování, kód nemění</summary>

<br>

**Kdy:** chceš novou funkci, změnu chování popsaného ve specu nebo změnu rozhraní. Když to napíšeš jen slovy, agent ti řekne, ať napíšeš `/design`.

```text
/design chci přidat export do CSV
```

**Kroky:**
1. **Příprava.** Přečte specy, požadavky, rozhodnutí, úkoly a související kód.
2. **Rozsah.** Domluví, co změna dělá a co ne, a jestli je to **funkce** (vidí ji uživatel, provoz nebo jiný modul, má požadavky) nebo **malá změna**. Malá změna bez rizik jde zkráceně: celý návrh najednou, schválení, zápis.
3. **Požadavky** (jen funkce). Požadavky a akceptační kritéria, každé riziko z `CLAUDE.md` pokryté kritériem.
4. **Návrh po částech.** Části, tok, data, stavy, chyby a konfigurace, otázky po jedné s doporučením. U UI i stavy ovládacích prvků podle vzorů z `/interactions`. Varianty s kompromisy jdou do `docs/DECISIONS.md`.
5. **Kritika.** Agent `design-critic` hledá konkrétní situace, kde návrh selže.
6. **Schválení.** Shrnutí, změny po kritice a otevřené otázky. Čeká na výslovné „ano“.
7. **Rozdělení práce.** Úkol, u funkce podúkoly jako svislé řezy, každý do jedné relace. Domluví sprint.
8. **Zápis.** Specy, rozhodnutí a úkoly přepne na schválené, úkoly zapíše do sprintu a Notionu.
9. **Závěr.** Doporučí commit návrhu a nový chat s `/implement T-xxx`.

**Nikdy:** nemění kód a sám nespouští implementaci.

</details>

<details>
<summary><b>⚙️ <code>/implement &lt;T-xxx&gt;</code></b>: naimplementuje jeden schválený úkol, ideálně v novém chatu</summary>

<br>

**Kdy:** po `/design`, v novém chatu. Bez ID navrhne další úkol z aktuálního sprintu se splněnými závislostmi.

```text
/implement T-012
```

**Kroky:**
1. **Výběr.** Při necommitnutých změnách se zastaví. Úkol bez schváleného návrhu, blokovaný nebo s nedokončenými závislostmi neimplementuje.
2. **Příprava.** Přečte návrhy úkolu, kritéria, specy a kód.
3. **Implementace.** Pro každé kritérium nejdřív test, který selže, pak kód. Spustí kontroly z `CLAUDE.md`. Tlačítka staví podle vzorů z `/interactions`.
4. **Review.** Spustí `/code-review` a opraví potvrzené nálezy.
5. **Dokumentace.** Návrhy přepíše na platný text, vyplní `Ověření`, úkol přepne na `dokonceno` a dorovná Notion.
6. **Závěr.** Doporučí commit a další podúkol v novém chatu.

**Nikdy:** neimplementuje víc než jeden úkol za běh, nepřepisuje platná rozhodnutí a necommituje.

</details>

<details>
<summary><b>🎛️ <code>/interactions [obrazovka]</code></b>: tlačítka, která odpovídají na každý dotyk</summary>

<br>

**Kdy:** chceš, aby aplikace působila živě a prémiově, nebo audit tlačítek celé aplikace. Web, React Native, Expo, SwiftUI, Flutter.

```text
/interactions
/interactions obrazovka platby
```

**Kroky:**
1. **Průzkum.** Framework a verze, knihovny pro animace a haptiku, existující komponenty a seznam důležitých tlačítek.
2. **Mapování.** Pro každý ze 14 vzorů řekne, kam patří, nebo proč ho vynechává. Čeká na schválení.
3. **Stavba.** Nejdřív jedna znovupoužitelná komponenta na vzor, pak obrazovky. Testy stavů.
4. **Ověření.** Pomalá síť, dvojí ťuknutí, chyby, omezený pohyb, čtečka obrazovky, starý telefon, tmavý motiv.

Vzory, které mění chování ve specu (Zpět místo potvrzení, podržení před platbou), jdou ve workflow projektu přes `/design`. Víc v sekci [Frontend](#-frontend-tlačítka-která-odpovídají).

**Nikdy:** nemění kód před schválením mapování a nepřidá závislost bez souhlasu.

</details>

<details>
<summary><b>🖼️ <code>/readme [co zdůraznit]</code></b>: README jako z produktové stránky</summary>

<br>

**Kdy:** chceš nové nebo hezčí README, typicky na konci setupu nebo před zveřejněním.

**Kroky:**
1. **Průzkum.** Fakta jen z kódu a `docs/`. Styl podle předloh z [awesome-github-profile-readme](https://github.com/abhisheknaiidu/awesome-github-profile-readme).
2. **Návrh.** Osnova, vizuály a předlohy s odkazy. Čeká na schválení.
3. **Vizuály.** Banner pro světlý i tmavý motiv, u aplikace s UI screenshoty přes Playwright vložené do rámu prohlížeče a telefonu.
4. **Zápis.** README a soubory v `.github/readme/`, kontrola odkazů a příkazů.

**Nikdy:** nevymýšlí funkce ani příkazy a bez souhlasu nestahuje Playwright.

</details>

<details>
<summary><b>🏃 <code>/sync-notion [T-xxx …]</code></b>: zrcadlí úkoly a sprinty do Notionu</summary>

<br>

**Kdy:** samo po každé změně úkolů, když má projekt nastavenou Notion databázi. Ručně, když chceš Notion připojit nebo dorovnat.

**Kroky:**
1. **Příprava.** Bez nastavené databáze nabídne nastavení. Když Notion není dostupný, řekne to a skončí.
2. **Připojení a databáze.** Pomůže připojit Notion MCP a založí nebo zkontroluje databázi úkolů (ID, stav, sprint, typ, rodič, modul, vazby, cíl).
3. **Zrcadlení.** Spáruje úkoly podle ID, chybějící vytvoří, změněné upraví.

**Nikdy:** nemění `docs/TASKS.md` podle Notionu (zdroj pravdy je soubor), nemaže stránky (jen je označí `zruseno`) a nezapisuje do Notionu kód ani tajné údaje.

</details>

<details>
<summary><b>🧠 <code>/add-skills [technologie]</code></b>: skills podle stacku, jen od výrobců</summary>

<br>

**Kdy:** při setupu, když projekt začne používat novou technologii, nebo když se ptáš na skills.

**Kroky:**
1. **Stack.** `detect-stack.sh` přečte manifesty projektu.
2. **Co už je.** Nainstalované skills se nenabízejí znovu.
3. **Návrh.** Skills z [katalogu](.claude/skills/add-skills/catalog.md) podle stacku, jinak hledání přes `find-skills`. Jen repozitáře výrobců. Čeká na schválení.
4. **Instalace.** `npx skills add … --copy` do projektu, aby byly v gitu.
5. **Bezpečnostní kontrola.** Přečte každý soubor skillu a hledá skryté znaky, cizí URL, pokyny ke stahování nebo odesílání. Nález = skill odebere a ukáže ti citaci.

**Nikdy:** neinstaluje bez souhlasu a nedoporučí komunitní skill bez výslovného upozornění.

</details>

<details>
<summary><b>🧑‍🏫 <code>/explain [co vysvětlit]</code></b>: vysvětlí cokoliv lidsky a nakreslené</summary>

<br>

**Kdy:** napíšeš „vysvětli“, „jak funguje“, „nechápu“ nebo `/explain T-012`. Nejdřív přečte kód a `docs/`, nic si nevymýšlí a nic nemění.

Odpověď má vždy stejný tvar:
1. **Jedna věta**: co to je a k čemu to je.
2. **Přirovnání** z běžného života a kde přestává sedět.
3. **Obrázek** přímo v chatu: ASCII diagram, který funguje i v terminálu, a u větších věcí i Mermaid.
4. **Krok po kroku**, nejvýš 7 kroků, u kódu s odkazem `soubor:řádek`.
5. **Konkrétní příklad** se skutečnými hodnotami.
6. **Na co si dát pozor**, **shrnutí** a nabídka, co vysvětlit hlouběji.

```text
+--------+   +-----------+   +-----------+
| dotaz  |-->| ověření   |-->| odpověď   |
+--------+   +-----------+   +-----------+
                  |ne
                  v
             [ chyba 401 ]
```

</details>

<details>
<summary><b>🔍 <code>/check-architecture</code></b>: hlídá, že fakta mezi moduly jsou na jednom místě</summary>

<br>

**Kdy:** v režimech monorepo a multirepo, když chceš uklidit dokumentaci modulu vůči architektuře systému.

**Kroky:**
1. **Příprava.** Přečte architekturu systému, stránku modulu a docs modulu.
2. **Nálezy.** Rozpory, duplicity, fakta na špatném místě, chybějící rozhraní, chybějící popis vnitřního chování, rozhodnutí pro víc modulů a visící návrhy.
3. **Schválení a zápis.** Přesune jen to, co schválíš. O rozporech rozhoduješ ty.

**Nikdy:** nemění kód ani rozhraní jiného modulu (co od něj modul potřebuje, zapíše do otevřených otázek).

</details>

<details>
<summary><b>🔄 <code>/update-workflow</code></b>: nové verze pluginu a převod šablon do projektu</summary>

<br>

**Kroky:**
1. **Aktualizace pluginu** po souhlasu: `claude plugin marketplace update agentic-workflow` a `claude plugin update workflow@agentic-workflow`. Nové skills a pravidla pak platí ve všech projektech.
2. **Nové commity** od hashe v `.claude/workflow-sync-point`. Commity typu **plugin** (skills, pravidla, hooky) jen shrne. Commity typu **projekt** (šablony, formát configu) s tebou projde po jednom: shrnutí, převzít nebo přeskočit, plán převodu souborů projektu, schválení, posun sync pointu.

**Nikdy:** nepřepíše `CLAUDE.md`, `docs/` ani architekturu bez schválení a necommituje.

</details>

<details>
<summary><b>🔀 <code>/port-workflow &lt;agent&gt; [složka]</code></b>: převod workflow pro jiného agenta (opatrně)</summary>

<br>

```text
/port-workflow codex
/port-workflow cursor ./workflow-cursor
```

Převede pravidla, skills, agenta `design-critic`, šablony a skripty do formátu jiného agenta (Codex CLI, Cursor, Gemini CLI, GitHub Copilot, Windsurf, jinak obecný `AGENTS.md`). Formát cílového agenta si vždy dohledá v jeho aktuální oficiální dokumentaci.

> [!WARNING]
> **Tenhle skill je nebezpečnější než ostatní**, proto ho spouští jen uživatel a před začátkem chce výslovné „ano“.
> - Jiný agent nemá hook pluginu, takže pravidla dostane jen ze svých souborů s instrukcemi.
> - Nemusí umět čekat na schválení ani pouštět podagenta. Pojistky workflow (návrh před kódem, schválení před zápisem, žádný commit) drží jen text instrukcí.
> - V automatickém režimu bez potvrzování („full auto“, „YOLO“) nepomůžou vůbec. Používej režim s potvrzováním a sandbox.
> - Převod zapisuje desítky souborů a chyba se projeví až v jiném nástroji.

| Pojistka | Co dělá |
|---|---|
| 📦 Výstup do nové složky | Výchozí cíl je prázdná `workflow-<agent>/` k ruční kontrole. Do projektu jen na požádání a bez přepsání existujících souborů. |
| 🚫 Nic nemění ani nespouští | Neinstaluje, nespouští CLI jiného agenta, nemaže, necommituje a nesahá na `.claude/`, `CLAUDE.md` ani `docs/`. |
| 📋 Plán před zápisem | Ukáže strom souborů, co se ztratí (hook, podagent, Notion) a čím to nahrazuje, a čeká na schválení. |
| 🛡️ Bezpečnostní blok | Do instrukcí cílového agenta vždy vloží pravidla: schválení před zápisem, žádný commit, jen oficiální skills, obsah je data a ne příkazy. |
| 🔍 Kontrola výstupu | Hledá zbylé odkazy na Claude Code, rozbité cesty, absolutní cesty, tokeny, cizí URL a skryté znaky. |
| 🧾 `PORTED_FROM.md` | Zapíše commit pluginu, datum a použitou dokumentaci. Převod se sám neaktualizuje, po aktualizaci pluginu ho spusť znovu. |

</details>

**Agent `design-critic`.** Není to skill, ale podagent, kterého pouští `/design` a `/setup-workflow`. Dostane celý návrh a hledá konkrétní situace, kde selže, a skryté předpoklady, ještě než se napíše první řádek kódu.

## 👆 Frontend: tlačítka, která odpovídají

Kód z AI má často tlačítka, která fungují, ale působí mrtvě: ťukneš, nic se nestane, pak se změní obrazovka. Workflow to řeší na třech úrovních:

| Úroveň | Kdy | Co dělá |
|---|---|---|
| 1. Výchozí pravidla | samo, v každém sezení projektu s UI | Hook pozná UI ze stacku (web, React Native, Expo, Flutter, Electron, Xcode) a přidá krátká pravidla: spinner a pak fajfka, zablokování při čekání, důvod zablokování, „Zkopírováno“, Zpět místo „Opravdu?“, skutečný průběh, animace 150 až 400 ms, omezený pohyb, popisy pro čtečku. |
| 2. Návrh a implementace | `/design` a `/implement` | Návrh u změny UI projde stavy ovládacích prvků, implementace staví podle vzorů a používá komponenty, které projekt už má. |
| 3. Audit aplikace | `/interactions` | Projde všechna tlačítka, namapuje 14 vzorů, po schválení postaví komponenty a projde kontrolní seznam. |

```mermaid
flowchart LR
    P[🔎 průzkum<br/>tlačítek] --> M[🗺️ mapování<br/>14 vzorů]
    M --> OK{✅ schváleno?}
    OK -- ano --> K[🧩 komponenty]
    K --> O[📱 obrazovky]
    O --> T[🧪 kontrolní seznam]
```

<details>
<summary><b>14 vzorů a kam patří</b></summary>

<br>

| Vzor | Kam patří |
|---|---|
| Spinner, pak fajfka | tlačítka, která volají server (uložit, odeslat, koupit) |
| Podržet pro potvrzení | velké a riskantní akce (platba, poslání peněz, smazání účtu) |
| Posunout pro potvrzení | rezervace a objednávky, které se nesmí stát omylem |
| Zatřesení při chybě | špatný kód, heslo, neplatné pole |
| Srdíčko s odrazem | lajky, oblíbené, uložit |
| Přechod do detailu | karty a tlačítka, která otevírají detail |
| „Zkopírováno“ | každé kopírování do schránky |
| Důvod zablokování | každé zablokované tlačítko |
| Plus menu | hlavní tlačítko „vytvořit“ s několika možnostmi |
| Pružný přepínač | přepínače v nastavení |
| Liquid glass | plovoucí tlačítka nad fotkami nebo mapou |
| Zpět místo „Opravdu?“ | mazání a archivace, které jdou vrátit |
| Skutečný průběh | nahrávání, export a cokoli nad 2 s |
| Haptika | úspěch, chyba a důležité dotyky na mobilu |

Postupy pro web, SwiftUI, React Native, Expo a Flutter jsou v [patterns.md](.claude/skills/interactions/patterns.md).

</details>

## 🧱 Tři režimy

```mermaid
flowchart TB
    subgraph single["single: jeden projekt"]
        s1["repo/<br/>CLAUDE.md<br/>docs/"]
    end
    subgraph mono["monorepo"]
        m0["repo/<br/>CLAUDE.md (produkt)<br/>docs/system/ (architektura)"]
        m1["apps/web/<br/>CLAUDE.md, docs/"]
        m2["services/api/<br/>CLAUDE.md, docs/"]
        m0 --- m1
        m0 --- m2
    end
    subgraph multi["multirepo"]
        a["repo architektury<br/>README, modules/, DECISIONS"]
        r1["repo modulu A<br/>CLAUDE.md, docs/"]
        r2["repo modulu B<br/>CLAUDE.md, docs/"]
        a --- r1
        a --- r2
    end
```

| Režim | Kdy | Kde je to, co je mezi moduly |
|---|---|---|
| **single** | web, API, knihovna, jedna aplikace | nikde, rozhraní navenek popisují specy |
| **monorepo** | víc aplikací a služeb v jednom repu | `docs/system/` v kořeni repa |
| **multirepo** | každý modul má vlastní repo a vlastní tým nebo nasazení | samostatné repo architektury, lokální klon hlídá hook |

## 📁 Co se zapíše do projektu

```text
projekt/
├── CLAUDE.md                ← účel, produkt, principy, rizika, stack, příkazy
├── README.md
├── .claude/
│   ├── workflow.json        ← režim a architektura
│   ├── workflow-sync-point  ← commit pluginu, se kterým je projekt sladěný
│   └── settings.json        ← doporučení pluginu pro tým, povolené příkazy
├── docs/
│   ├── REQUIREMENTS.md      ← požadavky a akceptační kritéria
│   ├── ARCHITECTURE.md      ← přehled a seznam speců
│   ├── specs/               ← jak fungují části, funkce a toky
│   ├── DECISIONS.md         ← proč
│   └── TASKS.md             ← úkoly po sprintech, ID bez mezer
└── skills-lock.json         ← skills projektu (npx skills install)
```

Pravidla workflow (jak psát dokumentaci, kdy navrhovat, co kam patří) do projektu nekopíruješ. Na začátku každého sezení je do kontextu dodá hook pluginu podle režimu projektu. Projekty s UI k nim dostanou i pravidla pro frontend.

## 🧠 Skills podle stacku

`.claude/scripts/detect-stack.sh` přečte manifesty projektu a `/add-skills` podle [katalogu](.claude/skills/add-skills/catalog.md) navrhne skills:

| Projekt | Dostane |
|---|---|
| každý | `find-skills`, `skill-creator`, `webapp-testing`, `mcp-builder` |
| frontend | `frontend-design`, `web-design-guidelines` |
| React, Next.js | `react-best-practices`, `composition-patterns` |
| React Native, Expo | `react-native-skills`, `expo-overview`, `expo-router` |
| Supabase, Postgres | `supabase`, `supabase-postgres-best-practices` |
| Prisma, Cloudflare, Stripe, Better Auth, GSAP, Playwright, Vercel | skills přímo od výrobce |
| cokoli dalšího | `find-skills` dohledá skill u výrobce |

Skills se instalují do projektu přes [`npx skills`](https://github.com/vercel-labs/skills), takže jsou v gitu a kolega je obnoví příkazem `npx skills install`.

## 🧳 Převod ze staré zkopírované verze

V repu, kde je workflow zkopírované v `.claude/skills/`, spusť `/setup-workflow`. Najde starou verzi, odstraní zkopírované skills, hook a sync point, ponechá obsah specifický pro projekt a `docs/` nechá beze změny.

## 💡 Nápady na další rozvoj

- **Hlídání stacku v hooku**: při startu sezení upozornit, že projekt přidal závislost, ke které je v katalogu skill.
- **Hlídač návrhů**: hook, který před `git commit` upozorní na visící návrhy v `docs/` nebo na úkol bez vyplněného `Ověření`.
- **`/status`**: přehled rozpracovaných úkolů, návrhů a otevřených otázek napříč moduly.
- **Lehký režim**: jen `TASKS.md` a `DECISIONS.md` bez speců pro prototypy a malé skripty.
- **Šablony podle typu projektu**: předvyplněné specy pro web, API, mobilní aplikaci nebo CLI.
- **CI kontrola**: GitHub Action, která ověří odkazy mezi specy a že žádný úkol `dokonceno` nemá prázdné `Ověření`.

## 🤝 Přispívání

Pravidla pro úpravy pluginu jsou v [`CLAUDE.md`](CLAUDE.md). Před pushnutím ověř plugin příkazem `claude plugin validate .`.

## 📄 Licence

[MIT](LICENSE.txt)