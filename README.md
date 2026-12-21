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

**1. Get the installer plugin** (once per machine). Paste these two commands into Claude Code one at a time, each as a separate message:

```text
/plugin marketplace add bobcermak/agentic-workflow
```

```text
/plugin install workflow@agentic-workflow
```

Then restart Claude Code.

**2. Install the workflow into the project** (once per repo). Open Claude Code in any git repo without the workflow: the agent offers to install it by itself, just say yes. If you said no before, you can still paste:

```text
/install-workflow
```

Optionally add the project name (`/install-workflow my-app`). Without it, the name of the repo folder is used.

Before copying, the agent asks how to install it: **into git** (recommended, everyone who clones the repo gets it) or **only locally** (for a shared repo such as a school or team project where others don't want it: the workflow files go to `.gitignore` and the hook to `.claude/settings.local.json`). Running `/install-workflow` in a project that already has the workflow in git can switch it to the local install.

Installation copies the workflow into the project's `.claude/` and continues straight into setup. From then on everything lives in the project: `/setup-workflow`, `/update-workflow`, `/design`, `/implement` and the rest. With the install into git, a teammate who clones the repo has it all without installing anything. If you decline the offer, the agent won't ask in that repo again.

**3. Work.** Type `/design I want to add a CSV export`. The agent walks you through the design and writes the tasks into the sprint and into Notion. Then open a new chat and type `/implement T-xxx`.

> [!TIP]
> Updating the workflow in a project: `/update-workflow`, run in that project. Other projects stay on their version. You can also install the plugin from the terminal: `claude plugin marketplace add bobcermak/agentic-workflow && claude plugin install workflow@agentic-workflow`.

> [!NOTE]
> The skills, rules and templates of the workflow are written in Czech.

---

## ✨ Features

| | |
|---|---|
| 📦 **Everything in the project** | Skills, the agent, rules, templates and the hook are copied into the project's `.claude/` and versioned in its git, or kept only on your machine with the local install. The plugin on your machine is only the installer. |
| 🧱 **Three modes** | A single project, a monorepo with several modules, or several repos with a separate architecture repo. |
| 🤖 **Design and implementation under control** | Only you run `/design` and `/implement`. After the design the agent recommends a new chat, so implementation starts with a clean context built only from `docs/`. It waits for your approval before every write. |
| 🪙 **The right model for the task** | Every skill and agent has a recommended model, and the agent adjusts it to the task: `/implement` handles a routine task on Sonnet and hands a hard one to Opus. Wide searches go to subagents, so the main context stays small. See [Models by task](#-models-by-task). |
| 🧠 **Skills by stack** | Setup detects whether you do frontend, backend, mobile or databases and offers official vendor skills. A backend project doesn't get frontend skills. |
| 🛡️ **Safe skills** | Only official vendor repositories, installed only with your consent and with every file checked for prompt injection afterwards. |
| 🎨 **UI that isn't slop** | Projects with a UI get rules against the defaults that give generated UI away (even spacing everywhere, three equal cards, gradient text, animation on every section, lorem ipsum). Screenshots, videos and links you paste as inspiration are saved by `/inspiration` with what exactly you like, and `/visual-design` and `/design` build on them. `/visual-design` picks one direction with you and checks the result with a blind critic; `/interactions` makes every button respond. |
| 🖼️ **README like a product page** | `/readme` creates a banner, badges, app screenshots in browser and phone frames and an architecture diagram. |
| 🏃 **Sprints and Notion** | Task IDs go up without gaps and are split into sprints. Every change is mirrored to a Notion database automatically. |
| 🧑‍🏫 **Explains anything** | `/explain` explains code, a spec, a decision or a bug in plain language, step by step, with a drawing right in the chat. |
| 🧩 **Your own skills and agents** | When the agent repeats a procedure, it offers to turn it into a project skill (`/create-skill`). A repeated standalone task such as a review or research becomes a subagent with its own context and minimal tools (`/create-agent`). |
| 🔀 **Port to another agent** | `/port-workflow` converts the whole workflow for Codex, Cursor, Gemini CLI, Copilot or Windsurf. Carefully, see below. |
| 🔄 **Updates per project** | `/update-workflow` brings the new version into one project, keeps the project's own edits and applies template changes. One plan, one approval. |

## 🚀 What setup does

Setup asks for the mode, creates `docs/`, `.claude/workflow.json` and `.claude/workflow-sync-point`, asks whether to mirror tasks to Notion (and only then connects it and creates or picks a database), fills in `CLAUDE.md`, requirements and the architecture with specs step by step with you, and offers skills for your stack. With existing code it first goes through what is in the repo and only verifies.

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
| `/install-workflow` | copying the workflow into a project (into git or only locally), switching a project to the local install, migrating an old version (from the plugin; the agent offers it by itself in a repo without the workflow) | the agent after your yes, or you |
| `/setup-workflow` | setting up the project, filling in what is missing, migrating an old version | you |
| `/design` | a new feature or a change in behavior | only you |
| `/implement` | implementing an approved task, one task per new chat | only you |
| `/readme` | a professional README with a banner, badges, device mockups and a diagram | the agent or you |
| `/sync-notion` | mirroring tasks and sprints to Notion, connecting Notion | the agent or you |
| `/add-skills` | skills for your stack or for a new technology | the agent or you |
| `/visual-design` | a look that doesn't read as a template: one visual direction, tokens (type, spacing, colour, radius, motion), applied to components and screens, then checked against the tells of templated UI and by the blind `ui-critic` | the agent or you |
| `/inspiration` | saving screenshots, videos and links you send as inspiration into `docs/inspiration/` with a catalog of what exactly to take, what to leave and where it was used; overview, recurring principles, cleanup | the agent or you |
| `/interactions` | buttons that respond to every tap: 14 patterns (spinner and checkmark, hold to confirm, Undo, haptics...) as components | the agent or you |
| `/explain` | step-by-step explanation of anything, with a picture in the chat | the agent or you |
| `/port-workflow` | converting the whole workflow for an agent other than Claude Code (from the plugin) | only you |
| `/check-architecture` | checking that facts between modules are in the right place | you |
| `/update-workflow` | bringing a new workflow version into this project only (also in the plugin, for a project with an old or broken copy) | you |
| `/create-skill` | turning a procedure the project repeats into its own skill; the agent offers it by itself and writes it after your approval | the agent or you |
| `/create-agent` | turning a repeated standalone task (review, research, tests) into the project's own subagent with its own context and minimal tools; the agent offers it by itself and writes it after your approval | the agent or you |

You run only `/design`, `/implement` and the skills that manage the workflow itself (`/install-workflow`, `/setup-workflow`, `/update-workflow`, `/check-architecture`, `/port-workflow`). Everything else the agent starts by itself when the situation in its row comes up, and still asks before anything it installs or writes. `/implement` checks every task that changes the UI against the tells of templated UI and with `ui-critic` on its own.

The `design-critic` agent looks for concrete situations where the design fails, before the first line of code is written. The `ui-critic` agent sees only screenshots and names what makes the UI look templated or generated.

## 🪙 Models by task

The workflow doesn't run everything on the most expensive model. Each skill and agent has a recommended `model:` in its frontmatter, which applies only while it runs:

| Recommended model | Used by | Why |
|---|---|---|
| **Opus** | `/design`, `/check-architecture`, `/setup-workflow`, `/visual-design`, `design-critic` | decisions, architecture, critique and taste, where a mistake is expensive |
| **Sonnet** | `/implement`, `/interactions`, `/inspiration`, `/update-workflow`, `/explain`, `/readme`, `/add-skills`, `/create-skill`, `/create-agent`, `ui-critic` | implementing an approved design and everyday work |
| **Haiku** | `/sync-notion` | mechanical mirroring |

**The agent adjusts it to the task, in every skill and agent.** It reads the task first, then picks the model. A running skill can't switch its own model, so the agent hands the part that needs another one to a subagent and tells you why. For example:

- `/implement` does a routine task on Sonnet and hands concurrency, security, payments, irreversible migrations or a bug with an unclear cause to Opus.
- `/visual-design` picks the direction on Opus and can hand the building of screens to Sonnet.
- `/sync-notion` mirrors tasks on Haiku and moves to Sonnet when the database doesn't match.
- `design-critic` runs on Opus, or on Sonnet for a small design inside one module.

Work that keeps failing goes to a stronger model once. The criteria for every skill and agent are in `.claude/workflow/models.md`.

The rules add a section **Models and tokens**: the agent hands wide searches, long logs and test output to a subagent and keeps only the conclusion, picks `haiku`, `sonnet` or `opus` for each subagent it starts, and does small tasks itself instead of starting a subagent with an empty context. When a task turns out too big for one pass, `/implement` recommends splitting it with `/design`. Only you switch the session's model with `/model`. `/create-agent` and `/create-skill` give new agents and skills the cheapest model that can handle the job.

**Fixing a model.** To turn the choice off for a skill or agent, just ask in the chat, for example "run implement on Opus" or "put design back to default". The agent writes the override into `.claude/workflow.json` and applies it:

```json
{
  "mode": "single",
  "model.implement": "opus",
  "model.design-critic": "sonnet",
  "model.visual-design": "session"
}
```

The value is `haiku`, `sonnet`, `opus`, a full model ID, or `session` (no model of its own, the skill runs on your session's model). A model set this way is fixed and the agent doesn't change it. Removing the key returns the recommended model and the choice by task. The defaults live in `.claude/workflow/models.txt`, and `.claude/workflow/scripts/apply-models.sh` writes the `model:` line of each skill and agent from both files. `/update-workflow` runs it after every update, so your choices survive new versions without merge conflicts.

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
│   ├── skills/              ← workflow skills (/design, /implement, /update-workflow...) and vendor skills
│   ├── agents/              ← design-critic, ui-critic and the project's own subagents (/create-agent)
│   ├── workflow/            ← rules, templates and scripts of the workflow
│   ├── workflow.json        ← mode and architecture
│   ├── workflow-sync-point  ← workflow commit the project is in sync with
│   └── settings.json        ← the session hook (settings.local.json with the local install), allowed commands
├── docs/
│   ├── REQUIREMENTS.md      ← requirements and acceptance criteria
│   ├── ARCHITECTURE.md      ← overview and list of specs
│   ├── specs/               ← how parts, features and flows work
│   ├── DECISIONS.md         ← why
│   └── TASKS.md             ← tasks by sprint, IDs without gaps
└── skills-lock.json         ← project skills (npx skills install)
```

The workflow rules (how to write docs, when to design, what goes where) are in `.claude/workflow/rules/`. At the start of every session the project's hook adds the ones for the project's mode to the context.

## 🧠 Skills by stack

`.claude/workflow/scripts/detect-stack.sh` reads the project's manifests and `/add-skills` suggests skills based on the [catalog](.claude/skills/add-skills/catalog.md):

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
> - Another agent doesn't have the workflow's hook, so it gets the rules only from its own instruction files.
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

Run it in the project you want to update. It changes only that project, so each project moves to a new version when you decide.

1. From the hash in `.claude/workflow-sync-point` it goes through this repo's new commits on GitHub.
2. It prepares everything up front: updated skills, agent, rules, scripts and templates, merges that keep the project's own edits, and the changes to the project's files (including existing records) for commits that change templates.
3. It shows one plan and asks once. You can drop or change anything in your answer. After that it does everything by itself and reports what changed.

## 🧳 Migrating

- **A project that used the workflow as a plugin**: update the plugin and run `/install-workflow` in the project. It copies the workflow in, keeps the sync point, and `/update-workflow` then applies the template changes.
- **An old copied version** (with `architecture-status.sh`): run `/install-workflow`. It replaces the old skills, and setup removes the old hook, keeps the project-specific content and leaves `docs/` untouched.
- **A project with the workflow in git that should keep it only locally**: run `/install-workflow` and choose the local install. It adds the workflow paths to `.gitignore`, moves the hook to `.claude/settings.local.json` and, after your approval, removes the tracked files from git with `git rm --cached` (they stay on your disk). You commit the result yourself.
- **The hook from an older version** (`bash "$CLAUDE_PROJECT_DIR/.claude/workflow/scripts/session-start.sh"` without a check): `/update-workflow` replaces it with a command that first checks that the script exists, so a clone without the workflow no longer reports a hook error.

## 💡 Ideas for future development

- **Stack watching in the hook**: on session start, point out that the project added a dependency that has a skill in the catalog.
- **Draft watcher**: a hook that warns before `git commit` about pending drafts in `docs/` or a task without a filled-in `Verification`.
- **`/status`**: an overview of tasks in progress, drafts and open questions across modules.
- **Light mode**: only `TASKS.md` and `DECISIONS.md` without specs, for prototypes and small scripts.
- **Templates by project type**: prefilled specs for a website, API, mobile app or CLI.
- **CI check**: a GitHub Action that verifies links between specs and that no `done` task has an empty `Verification`.

## 🤝 Contributing

The rules for changing the workflow are in [`CLAUDE.md`](CLAUDE.md). Before pushing, validate the plugin with `claude plugin validate .`.

## 📄 License

[MIT](LICENSE.txt)

---

<div align="center">
  <sub>Made with ❤️ and Claude Code by</sub>
  <br />
  <a href="https://github.com/bobcermak"><b>bobcermak</b></a>
  <br /><br />
  <a href="https://github.com/bobcermak"><img src="https://img.shields.io/badge/GitHub-bobcermak-181717?style=flat-square&logo=github" alt="GitHub" /></a>
  <br /><br />
  <sub>If the workflow helps you, leave a ⭐</sub>
</div>