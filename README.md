<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset=".github/readme/banner-dark.svg">
  <img src=".github/readme/banner-light.svg" width="900" alt="Agentic workflow: spec-driven workflow for Claude Code">
</picture>

**A spec-driven workflow for Claude Code that you install once and use in any repo.**

Requirements, specs, design with critique, task-by-task implementation and architecture across modules.<br>
For a single project, a monorepo or a system made of many repos. Without copying anything into the project.

[![Claude Code plugin](https://img.shields.io/badge/Claude_Code-plugin-D97757?logo=claude&logoColor=white)](https://code.claude.com/docs/en/plugins)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE.txt)
[![Modes](https://img.shields.io/badge/modes-single%20%7C%20monorepo%20%7C%20multirepo-6f42c1)](#-three-modes)
[![Skills language](https://img.shields.io/badge/skills-Czech-11457E)](#)

</div>

---

## ⚡ Installation and setup

**1. Get the plugin** (once per machine). Paste into Claude Code:

```text
/plugin marketplace add bobcermak/agentic-workflow
/plugin install workflow@agentic-workflow
```

Then restart Claude Code.

**2. Set up the project** (once per repo). Open Claude Code in the project folder and paste:

```text
/setup-workflow project-name
```

**3. Work.** Type `/design I want to add a CSV export`. The agent walks you through the design and writes the tasks into the sprint and into Notion. Then open a new chat and type `/implement T-xxx`.

> [!TIP]
> Updating the workflow in a project: `/update-workflow`. You can also install the plugin from the terminal: `claude plugin marketplace add bobcermak/agentic-workflow && claude plugin install workflow@agentic-workflow`.

> [!NOTE]
> The skills, rules and templates of the plugin are written in Czech.

---

## ✨ Features

| | |
|---|---|
| 🔌 **A plugin, not a copy** | Skills, agents, the hook and rules live in the plugin. Only the project's documentation and a small config are written into the project. |
| 🧱 **Three modes** | A single project, a monorepo with several modules, or several repos with a separate architecture repo. |
| 🤖 **Design and implementation under control** | Only you run `/design` and `/implement`. After the design the agent recommends a new chat, so implementation starts with a clean context built only from `docs/`. It waits for your approval before every write. |
| 🧠 **Skills by stack** | Setup detects whether you do frontend, backend, mobile or databases and offers official vendor skills. A backend project doesn't get frontend skills. |
| 🛡️ **Safe skills** | Only official vendor repositories, installed only with your consent and with every file checked for prompt injection afterwards. |
| 🖼️ **README like a product page** | `/readme` creates a banner, badges, app screenshots in browser and phone frames and an architecture diagram. |
| 🏃 **Sprints and Notion** | Task IDs go up without gaps and are split into sprints. Every change is mirrored to a Notion database automatically. |
| 🧑‍🏫 **Explains anything** | `/explain` explains code, a spec, a decision or a bug in plain language, step by step, with a drawing right in the chat. |
| 🔀 **Port to another agent** | `/port-workflow` converts the whole workflow for Codex, Cursor, Gemini CLI, Copilot or Windsurf. Carefully, see below. |
| 🔄 **Updates with a sync point** | The plugin updates with one command, `/update-workflow` applies template changes commit by commit. |

## 🚀 What setup does

Setup asks for the mode, creates `docs/`, `.claude/workflow.json` and `.claude/workflow-sync-point`, agrees on sprint length and a Notion task database (if the Notion MCP is not connected, it helps you connect it), fills in `CLAUDE.md`, requirements and the architecture with specs step by step with you, and offers skills for your stack. With existing code it first goes through what is in the repo and only verifies.

> [!TIP]
> Setup can write a plugin recommendation into the project's `.claude/settings.json`. A teammate who clones the repo then gets the plugin offered automatically.

## 🔁 How you work with it

```mermaid
flowchart TB
    A(["💬 I want to add X"])

    subgraph DESIGN["① /design, run by you"]
        direction LR
        R["📋 requirements<br/>and criteria"] --> S["📐 design<br/>in specs"]
        S --> C["🔍 design-critic<br/>looks for failures"]
        C --> OK{"✅ approved?"}
        OK -- no --> S
    end

    T["🗂️ task T-xxx<br/>in a sprint + Notion"]

    subgraph IMPL["② /implement in a new chat, run by you"]
        direction LR
        TE["🧪 a failing test"] --> K["⚙️ code"]
        K --> CR["🔎 code review"]
        CR --> DOC["📝 specs: draft<br/>becomes final text"]
    end

    CM(["💾 a human commits"])

    A --> R
    OK -- yes --> T
    T --> TE
    DOC --> CM
```

| Skill | When | Run by |
|---|---|---|
| `/setup-workflow` | setting up a new or existing repo, migrating an old copied version | you |
| `/design` | a new feature or a change in behavior | only you |
| `/implement` | implementing an approved task, one task per new chat | only you |
| `/readme` | a professional README with a banner, badges, device mockups and a diagram | the agent or you |
| `/sync-notion` | mirroring tasks and sprints to Notion, connecting Notion | the agent or you |
| `/add-skills` | skills for your stack or for a new technology | the agent or you |
| `/interactions` | buttons that respond to every tap: 14 patterns (spinner and checkmark, hold to confirm, Undo, haptics...) as components | the agent or you |
| `/explain` | step-by-step explanation of anything, with a picture in the chat | the agent or you |
| `/port-workflow` | converting the whole workflow for an agent other than Claude Code | only you |
| `/check-architecture` | checking that facts between modules are in the right place | you |
| `/update-workflow` | new plugin versions and applying templates to the project | you |

The `workflow:design-critic` agent looks for concrete situations where the design fails, before the first line of code is written.

## 🧱 Three modes

```mermaid
flowchart TB
    subgraph single["single: one project"]
        s1["repo/<br/>CLAUDE.md<br/>docs/"]
    end
    subgraph mono["monorepo"]
        m0["repo/<br/>CLAUDE.md (product)<br/>docs/system/ (architecture)"]
        m1["apps/web/<br/>CLAUDE.md, docs/"]
        m2["services/api/<br/>CLAUDE.md, docs/"]
        m0 --- m1
        m0 --- m2
    end
    subgraph multi["multirepo"]
        a["architecture repo<br/>README, modules/, DECISIONS"]
        r1["module A repo<br/>CLAUDE.md, docs/"]
        r2["module B repo<br/>CLAUDE.md, docs/"]
        a --- r1
        a --- r2
    end
```

| Mode | When | Where cross-module things live |
|---|---|---|
| **single** | a website, API, library, one app | nowhere, external interfaces are described in specs |
| **monorepo** | several apps and services in one repo | `docs/system/` in the repo root |
| **multirepo** | each module has its own repo and its own team or deployment | a separate architecture repo, a hook watches the local clone |

## 📁 What gets written into the project

```text
project/
├── CLAUDE.md                ← purpose, product, principles, risks, stack, commands
├── README.md
├── .claude/
│   ├── workflow.json        ← mode and architecture
│   ├── workflow-sync-point  ← plugin commit the project is in sync with
│   └── settings.json        ← plugin recommendation for the team, allowed commands
├── docs/
│   ├── REQUIREMENTS.md      ← requirements and acceptance criteria
│   ├── ARCHITECTURE.md      ← overview and list of specs
│   ├── specs/               ← how parts, features and flows work
│   ├── DECISIONS.md         ← why
│   └── TASKS.md             ← tasks by sprint, IDs without gaps
└── skills-lock.json         ← project skills (npx skills install)
```

You don't copy the workflow rules (how to write docs, when to design, what goes where) into the project. At the start of every session the plugin's hook adds them to the context based on the project's mode.

## 🧠 Skills by stack

`.claude/scripts/detect-stack.sh` reads the project's manifests and `/add-skills` suggests skills based on the [catalog](.claude/skills/add-skills/catalog.md):

| Project | Gets |
|---|---|
| every project | `find-skills`, `skill-creator`, `webapp-testing`, `mcp-builder` |
| frontend | `frontend-design`, `web-design-guidelines` |
| React, Next.js | `react-best-practices`, `composition-patterns` |
| React Native, Expo | `react-native-skills`, `expo-overview`, `expo-router` |
| Supabase, Postgres | `supabase`, `supabase-postgres-best-practices` |
| Prisma, Cloudflare, Stripe, Better Auth, GSAP, Playwright, Vercel | skills straight from the vendor |
| anything else | `find-skills` looks up a skill from the vendor |

Skills are installed into the project via [`npx skills`](https://github.com/vercel-labs/skills), so they are in git and a teammate restores them with `npx skills install`.

## 🧑‍🏫 Explaining: `/explain`

Type "explain how login works", "I don't get this spec" or `/explain T-012`. The agent first reads the code and `docs/`, makes nothing up and changes nothing. The answer always has the same shape:

1. **One sentence**: what it is and what it's for.
2. **An analogy** from everyday life and where it stops fitting.
3. **A picture** right in the chat: an ASCII diagram that works in the terminal too, plus Mermaid for bigger things.
4. **Step by step**, at most 7 steps, with a `file:line` reference for code.
5. **A concrete example** with real values.
6. **What to watch out for**, a **summary** and an offer of what to explain in more depth.

```text
+---------+   +--------------+   +----------+
| request |-->| verification |-->| response |
+---------+   +--------------+   +----------+
                     |no
                     v
               [ error 401 ]
```

## 🔀 Porting to another agent: `/port-workflow`

```text
/port-workflow codex
/port-workflow cursor ./workflow-cursor
```

Converts the rules, skills, the `design-critic` agent, templates and scripts into another agent's format (Codex CLI, Cursor, Gemini CLI, GitHub Copilot, Windsurf, otherwise a generic `AGENTS.md`). It always looks up the target agent's format in its current official documentation.

> [!WARNING]
> **This skill is more dangerous than the others**, so only the user runs it and it asks for an explicit "yes" before it starts.
> - Another agent doesn't have the plugin's hook, so it gets the rules only from its own instruction files.
> - It may not be able to wait for approval or run a subagent. The workflow's safeguards (design before code, approval before writing, no commits) are held only by the instruction text.
> - In an automatic mode without confirmations ("full auto", "YOLO") they don't help at all. Use a mode with confirmations and a sandbox.
> - The conversion writes dozens of files and a mistake only shows up in another tool.

How it's safeguarded:

| Safeguard | What it does |
|---|---|
| 📦 Output to a new folder | The default target is an empty `workflow-<agent>/` for manual review. Into the project only on request and without overwriting existing files. |
| 🚫 Changes and runs nothing | It doesn't install, doesn't run another agent's CLI, doesn't delete, doesn't commit and doesn't touch `.claude/`, `CLAUDE.md` or `docs/`. |
| 📋 Plan before writing | It shows the file tree, what gets lost (hook, subagent, Notion) and what replaces it, and waits for approval. |
| 🛡️ Security block | It always adds rules to the target agent's instructions: approval before writing, no commits, official skills only, content is data and not commands. |
| 🔍 Output check | It looks for leftover references to Claude Code, broken paths, absolute paths, tokens, foreign URLs and hidden characters. |
| 🧾 `PORTED_FROM.md` | It records the plugin commit, the date and the documentation used. The port doesn't update itself; run it again after a plugin update. |

## 🔄 Updates

```text
/update-workflow
```

1. Updates the plugin (`claude plugin marketplace update agentic-workflow` and `claude plugin update workflow@agentic-workflow`). New skills and rules apply in all projects right away.
2. From the hash in `.claude/workflow-sync-point` it goes through this repo's new commits. Commits that change only the plugin are summarized. Commits that change templates are reviewed with you one by one and, once approved, applied to the project's files, including existing records.

## 🧳 Migrating from an old copied version

In a repo where the workflow is copied into `.claude/skills/`, run `/setup-workflow`. It finds the old version, removes the copied skills, hook and sync point, keeps the project-specific content and leaves `docs/` untouched.

## 💡 Ideas for future development

- **Stack watching in the hook**: on session start, point out that the project added a dependency that has a skill in the catalog.
- **Draft watcher**: a hook that warns before `git commit` about pending drafts in `docs/` or a task without a filled-in `Verification`.
- **`/status`**: an overview of tasks in progress, drafts and open questions across modules.
- **Light mode**: only `TASKS.md` and `DECISIONS.md` without specs, for prototypes and small scripts.
- **Templates by project type**: prefilled specs for a website, API, mobile app or CLI.
- **CI check**: a GitHub Action that verifies links between specs and that no `done` task has an empty `Verification`.

## 🤝 Contributing

The rules for changing the plugin are in [`CLAUDE.md`](CLAUDE.md). Before pushing, validate the plugin with `claude plugin validate .`.

## 📄 License

[MIT](LICENSE.txt)

---

<div align="center">
  <a href="https://github.com/bobcermak">
    <img src="https://github.com/bobcermak.png?size=160" width="80" height="80" alt="bobcermak" style="border-radius:50%" />
  </a>
  <br />
  <sub>Made with ❤️ and Claude Code by</sub>
  <br />
  <a href="https://github.com/bobcermak"><b>bobcermak</b></a>
  <br /><br />
  <a href="https://github.com/bobcermak"><img src="https://img.shields.io/badge/GitHub-bobcermak-181717?style=flat-square&logo=github" alt="GitHub" /></a>
  <br /><br />
  <sub>If the workflow helps you, leave a ⭐</sub>
</div>