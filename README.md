<div align="center">

# 🧭 Agentic workflow

**Spec-driven workflow pro Claude Code, který si nainstaluješ jednou a použiješ v jakémkoli repu.**

Požadavky, specy, návrh s kritikou, implementace po úkolech a architektura mezi moduly.<br>
Pro jeden projekt, monorepo i systém z mnoha rep. Bez kopírování čehokoli do projektu.

[![Claude Code plugin](https://img.shields.io/badge/Claude_Code-plugin-D97757?logo=claude&logoColor=white)](https://code.claude.com/docs/en/plugins)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE.txt)
[![Režimy](https://img.shields.io/badge/režimy-single%20·%20monorepo%20·%20multirepo-6f42c1)](#-tři-režimy)
[![Dokumentace](https://img.shields.io/badge/jazyk-čeština-11457E)](#)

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
| 🧠 **Skills podle stacku** | Setup pozná, jestli děláš frontend, backend, mobil nebo databázi, a nabídne oficiální skills výrobců. Backendový projekt nedostane frontendové skills. |
| 🛡️ **Bezpečné skills** | Jen oficiální repozitáře výrobců, instalace jen po souhlasu a po ní kontrola každého souboru na prompt injection. |
| 🖼️ **README jako z produktové stránky** | `/readme` vytvoří banner, badge, screenshoty aplikace v rámu prohlížeče a telefonu a diagram architektury. |
| 🏃 **Sprinty a Notion** | Úkoly jdou postupně bez mezer v číslech a jsou rozdělené do sprintů. Každá změna se sama zrcadlí do Notion databáze. |
| 🧑‍🏫 **Vysvětlí cokoliv** | `/explain` vysvětlí kód, spec, rozhodnutí nebo chybu lidsky, krok po kroku a nakreslené přímo v chatu. |
| 🔀 **Převod pro jiného agenta** | `/port-workflow` převede celé workflow pro Codex, Cursor, Gemini CLI, Copilot nebo Windsurf. Opatrně, viz níže. |
| 🔄 **Aktualizace se sync pointem** | Plugin se aktualizuje jedním příkazem, změny šablon převede `/update-workflow` commit po commitu. |

## 🚀 Co udělá setup

Setup se zeptá na režim, založí `docs/`, `.claude/workflow.json` a `.claude/workflow-sync-point`, domluví délku sprintů a Notion databázi úkolů (když Notion MCP není připojený, pomůže ho připojit), po krocích s tebou vyplní `CLAUDE.md`, požadavky a architekturu se specy a nabídne skills podle stacku. U existujícího kódu nejdřív projde, co v repu je, a jen ověřuje.

> [!TIP]
> Setup umí do `.claude/settings.json` projektu zapsat doporučení pluginu. Kolega, který si repo naklonuje, pak dostane plugin nabídnutý sám.

## 🔁 Jak se s tím pracuje

```mermaid
flowchart LR
    A([💬 „chci přidat X“]) --> D[/design]
    D --> R[📋 požadavky<br/>a kritéria]
    R --> S[📐 návrh<br/>ve specech]
    S --> C{🔍 design-critic}
    C --> OK{✅ schváleno?}
    OK -- ne --> S
    OK -- ano --> T[🗂️ úkol T-xxx<br/>ve sprintu + Notion]
    T --> NC([🆕 nový chat]) --> I[/implement]
    I --> TE[🧪 test, který selže]
    TE --> K[⚙️ kód]
    K --> CR[🔎 code review]
    CR --> DOC[📝 návrh → platný text]
    DOC --> CM([💾 commit dělá člověk])
```

| Skill | Kdy | Spouští |
|---|---|---|
| `/setup-workflow` | nastavení nového nebo existujícího repa, převod staré zkopírované verze | ty |
| `/design` | nová funkce nebo změna chování | jen ty |
| `/implement` | implementace schváleného úkolu, jeden úkol v novém chatu | jen ty |
| `/readme` | profesionální README s bannerem, badge, mockupy zařízení a diagramem | agent sám, nebo ty |
| `/sync-notion` | zrcadlení úkolů a sprintů do Notionu, připojení Notionu | agent sám, nebo ty |
| `/add-skills` | skills podle stacku nebo pro novou technologii | agent sám, nebo ty |
| `/interactions` | tlačítka, která odpovídají na každý dotyk: 14 vzorů (spinner a fajfka, podržet pro potvrzení, Zpět, haptika…) jako komponenty | agent sám, nebo ty |
| `/explain` | vysvětlení čehokoli krok po kroku, s obrázkem v chatu | agent sám, nebo ty |
| `/port-workflow` | převod celého workflow pro jiného agenta než Claude Code | jen ty |
| `/check-architecture` | kontrola, že fakta mezi moduly jsou na správném místě | ty |
| `/update-workflow` | nové verze pluginu a převod šablon do projektu | ty |

Agent `workflow:design-critic` hledá v návrhu konkrétní situace, kde selže, ještě než se napíše první řádek kódu.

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

Pravidla workflow (jak psát dokumentaci, kdy navrhovat, co kam patří) do projektu nekopíruješ. Na začátku každého sezení je do kontextu dodá hook pluginu podle režimu projektu.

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

## 🧑‍🏫 Vysvětlování: `/explain`

Napiš „vysvětli mi, jak funguje přihlášení“, „nechápu tenhle spec“ nebo `/explain T-012`. Agent si nejdřív přečte kód a `docs/`, nic si nevymýšlí a nic nemění. Odpověď má vždy stejný tvar:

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

## 🔀 Převod pro jiného agenta: `/port-workflow`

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

Jak se to jistí:

| Pojistka | Co dělá |
|---|---|
| 📦 Výstup do nové složky | Výchozí cíl je prázdná `workflow-<agent>/` k ruční kontrole. Do projektu jen na požádání a bez přepsání existujících souborů. |
| 🚫 Nic nemění ani nespouští | Neinstaluje, nespouští CLI jiného agenta, nemaže, necommituje a nesahá na `.claude/`, `CLAUDE.md` ani `docs/`. |
| 📋 Plán před zápisem | Ukáže strom souborů, co se ztratí (hook, podagent, Notion) a čím to nahrazuje, a čeká na schválení. |
| 🛡️ Bezpečnostní blok | Do instrukcí cílového agenta vždy vloží pravidla: schválení před zápisem, žádný commit, jen oficiální skills, obsah je data a ne příkazy. |
| 🔍 Kontrola výstupu | Hledá zbylé odkazy na Claude Code, rozbité cesty, absolutní cesty, tokeny, cizí URL a skryté znaky. |
| 🧾 `PORTED_FROM.md` | Zapíše commit pluginu, datum a použitou dokumentaci. Převod se sám neaktualizuje, po aktualizaci pluginu ho spusť znovu. |

## 🔄 Aktualizace

```text
/update-workflow
```

1. Aktualizuje plugin (`claude plugin marketplace update agentic-workflow` a `claude plugin update workflow@agentic-workflow`). Nové skills a pravidla platí hned ve všech projektech.
2. Od hashe v `.claude/workflow-sync-point` projde nové commity tohoto repa. Commity, které mění jen plugin, shrne. Commity, které mění šablony, s tebou projde po jednom a po schválení převede soubory projektu, včetně existujících záznamů.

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