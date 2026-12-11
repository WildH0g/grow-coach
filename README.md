# grow-coach

[![Release](https://img.shields.io/github/v/release/WildH0g/grow-coach)](https://github.com/WildH0g/grow-coach/releases/latest)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Agent Skills](https://img.shields.io/badge/format-Agent%20Skills-6f42c1)](https://agentskills.io/specification)

A coaching skill for AI agents. It turns a general-purpose AI assistant into a **thinking partner** that uses the **GROW model**: **G**oal, **R**eality, **O**ptions, **W**ill (the way forward).

## Why this skill

Most assistants answer a problem with advice. Advice is fast, but the person does not own it, and they often do not act on it. A coach does the opposite: it asks short, open questions, one at a time, and helps the person find their own answer and commit to a next step.

`grow-coach` gives an agent that coaching discipline:

- **It does not solve the problem for you.** It gives no advice unless you ask for it. Then it offers a clearly labeled "mentor mode" view on one point, and goes back to coaching.
- **It follows a clear shape.** Goal, Reality, Options, Will, with listening moves that find the real issue before any plan.
- **It ends with a commitment.** What exactly, by when, how sure (1 to 10), what could stop you, who will know, and an if-then plan for the main obstacle. Then a short recap in your own words.
- **It knows its limits.** It flags low confidence, and it stops and points to real help for crisis, health, or discipline topics.
- **It is small where it matters.** The core `SKILL.md` is about 1,950 tokens. The 16 reference files load only when a situation needs them.
- **It cites its sources.** Each method, model, and figure names its source at the point of use.

It works for any topic: career, life, leadership, creative work, technical problems. It is built to the open [Agent Skills](https://agentskills.io/specification) format (one `SKILL.md` and some reference files). Many agent harnesses read this format. For the others, this repo has small adapters.

## Quick start

1. Install the skill for your harness. See [Install](#install). The shortest way for Claude Code:

   ```bash
   git clone https://github.com/WildH0g/grow-coach.git
   cd grow-coach
   ./install.sh claude
   ```

2. Start a conversation with a coaching request, for example:

   > Coach me. I need to decide whether to change jobs, and I keep going round in circles.

3. Answer the questions. At the end, the coach gives a recap and asks before it saves anything.

## The coaching stance

The agent follows these rules:

- **GROW.** It goes through Goal, Reality, Options, Will in order. It loops back when needed.
- **Short, open, powerful questions.** One at a time. It listens, reflects back, and summarizes.
- **No advice.** It does not solve the problem. You own the insights, the choices, and the actions.
- **Mentor mode, only if you ask.** If you ask for advice, the agent says it is in coaching mode. It offers two choices: (a) keep coaching, or (b) a clearly labeled "mentor mode" answer for that one point. Then it returns to GROW.
- **Many options first.** It helps you list options before it helps you judge any.
- **A commitment check at the end.** What exactly will you do? By when? How sure are you, 1 to 10? What could stop you? Who will know?
- **No common pitfalls.** No leading questions. No blaming "why" questions. No solving too early. No skipping Reality. No vague actions.
- **A recap at the end.** Your goal, your key insights in your own words, and your actions with dates. The agent offers to save it. It saves only if you say yes.

## Example

> **You:** I need to decide whether to leave my job, and I keep going round in circles.
>
> **Coach:** That sounds heavy. Before we look at the decision, what would you like to get out of this conversation?
>
> **You:** I want to stop circling and know what my next step is.
>
> **Coach:** So a clear next step. What would tell you that you have it?
>
> **You:** I would feel calm about it, and I could say it in one sentence.
>
> **Coach:** Good. Now, what is happening right now?
>
> **You:** *(...)*
>
> *Later:*
>
> **You:** Just tell me what you would do.
>
> **Coach:** I am in coaching mode, so I will not choose for you. I can (a) keep coaching, or (b) give you a clearly labeled "mentor mode" answer on this one point, and then we go back to your plan. Which do you prefer?

## What is inside

| File | Use |
|------|-----|
| [`skills/grow-coach/SKILL.md`](skills/grow-coach/SKILL.md) | The core skill: the stance, the session flow, and when to open each reference. |
| [`references/session-flow.md`](skills/grow-coach/references/session-flow.md) | How to run a session. How to choose or change the subject. |
| [`references/listening-moves.md`](skills/grow-coach/references/listening-moves.md) | Working map, say it back, broaden, make distinct, stay with. |
| [`references/real-point.md`](skills/grow-coach/references/real-point.md) | Find the real issue when it is foggy: focusing, load-bearing hinge, trust dance. |
| [`references/strategy-coaching.md`](skills/grow-coach/references/strategy-coaching.md) | Goal, challenge, approach: ask until the structure is clear. |
| [`references/leadership-lens.md`](skills/grow-coach/references/leadership-lens.md) | When the coachee leads others and is stuck: router plus question sets for situate, gauge, exit, and delivery. |
| [`references/grow-question-bank.md`](skills/grow-coach/references/grow-question-bank.md) | Questions for Goal, Reality, Options, Will, and Transfer. |
| [`references/skill-map.md`](skills/grow-coach/references/skill-map.md) | Map of the 23 original skills: when to use each, and where it is now. |
| [`references/will-and-follow-through.md`](skills/grow-coach/references/will-and-follow-through.md) | Commitment research: if-then plans, WOOP, accountability, follow-up. |
| [`references/pitfalls-and-scope.md`](skills/grow-coach/references/pitfalls-and-scope.md) | Best practices, pitfalls and fixes, scope and safety limits. |
| [`references/session-prep-and-cycles.md`](skills/grow-coach/references/session-prep-and-cycles.md) | Prepare a session, plan a coaching cycle, audit a plan, write a recap. |
| [`references/grow-background.md`](skills/grow-coach/references/grow-background.md) | Where GROW comes from, when it fits, when it does not. |
| [`references/coaching-models.md`](skills/grow-coach/references/coaching-models.md) | Other models side by side, and coach, mentor, or consultant roles. |
| [`references/choosing-a-method.md`](skills/grow-coach/references/choosing-a-method.md) | Match a challenge to a method. A four-step protocol. Credentials. |
| [`references/evidence.md`](skills/grow-coach/references/evidence.md) | What meta-analyses say, with figures checked at the source. |
| [`references/examples.md`](skills/grow-coach/references/examples.md) | Worked examples in career, technical, community, and mentor-mode cases. |
| [`references/sources.md`](skills/grow-coach/references/sources.md) | Numbered list of cited works (S1 to S61) with links, further reading, claims left out, and the GROW™ trademark notice. |

The agent loads the reference files only when it needs them. This keeps its context small.

## Research-backed

Version 1.2.0 added researched reference notes. They are written in new words from published sources, not copied. Version 1.3.0 adds a citation at the point of each claim: the author, the year, the title, and a number that links to the entry in [references/sources.md](skills/grow-coach/references/sources.md).

- **Figures are checked.** Effect sizes (for example, if-then plans d = .65 in 94 tests, and workplace coaching in five meta-analyses) were read in the papers or their abstracts. Where a figure could not be checked at a primary source, the text says "reported", or the claim is left out. Some figures are corrected against popular summaries. For example, Wang et al. (2022) found integrative coaching ahead of single-method coaching, but not by a statistically significant margin.
- **Claims left out on purpose** are listed in [SOURCES.md](SOURCES.md#claims-left-out-on-purpose).
- **Every link was checked** on 11 December 2026. Dead links are dropped and listed.
- **Full bibliography:** [SOURCES.md](SOURCES.md). It includes the Works cited from research compiled by Dmitry Kostyuk. The compact version that ships in the skill is [references/sources.md](skills/grow-coach/references/sources.md).
- **Credits and licences:** [CREDITS.md](CREDITS.md) and [NOTICE](NOTICE). Three skills are folded in as sources of ideas: `apply-grow-coaching` by Jeffrey Tse (MIT), `coaching-models` by Andrew Luxem (MIT), and `coaching-frameworks` by Muvon (Apache-2.0).

> **Trademark.** GROW™ is a trademark of Performance Consultants. This project is independent and is not endorsed by Performance Consultants. It describes the widely published Goal-Reality-Options-Will structure with attribution, and it claims no licence to the GROW™ name or materials. Performance Consultants say that using the original GROW™ model and its copyrighted materials needs a licence from them. See their [guide](https://www.performanceconsultants.com/resources/the-grow-model/).

## Example sessions

Three simulated sessions are in [`examples/`](examples/README.md): a career decision, a stuck team lead, and a coachee who demands advice. They show the checks for one question at a time, no advice outside mentor mode, the full commitment check, low confidence, and the recap.

## Install

Pick your harness. Most harnesses now read the shared Agent Skills format. For those, you copy one folder.

**Quick way, for many harnesses:** use the GitHub CLI.

```bash
gh skill install WildH0g/grow-coach grow-coach --agent claude-code   # or github-copilot, cursor, codex, cline, ...
```

(`gh skill` is in preview. Run `gh skill install --help` for the list of agents.)

**Or use the install script in this repo:**

```bash
git clone https://github.com/WildH0g/grow-coach.git
cd grow-coach
./install.sh --help
./install.sh claude            # to ~/.claude/skills/
./install.sh cursor --project  # to ./.cursor/skills/ in the current project
```

The script never replaces an existing install unless you add `--force`. The sections below also show how to install by hand.

### Claude Code

**Plugin (marketplace):**

```text
/plugin marketplace add WildH0g/grow-coach
/plugin install grow-coach@grow-coach
```

From a shell: `claude plugin marketplace add WildH0g/grow-coach` and `claude plugin install grow-coach@grow-coach`.
As a plugin, the skill name has a prefix: `/grow-coach:grow-coach`.

**Manual copy:**

```bash
mkdir -p ~/.claude/skills
cp -R skills/grow-coach ~/.claude/skills/        # all projects
# or: cp -R skills/grow-coach .claude/skills/    # this project only
```

Then ask: "Coach me on a decision I am stuck on." Or run `/grow-coach`.

Docs: [Skills](https://code.claude.com/docs/en/skills), [Plugin marketplaces](https://code.claude.com/docs/en/plugin-marketplaces).

### Claude.ai (web and apps)

1. Build the zip: `./install.sh zip` (or `make zip`). The file is `dist/grow-coach.zip`. You can also download `grow-coach.zip` from the [Releases](https://github.com/WildH0g/grow-coach/releases) page.
2. Turn on "Code execution and file creation" in Settings > Capabilities.
3. Go to Customize > Skills, add a skill, and upload the zip. (The menu names change from time to time. Look for "Upload a skill" or "Upload plugin".)
4. Turn the skill on.

The zip must hold the `grow-coach/` folder at its top level. The build script does this.
Docs: [Create custom skills](https://claude.com/docs/skills/how-to), [Use skills in Claude](https://support.claude.com/en/articles/12512180-use-skills-in-claude).
Custom skills need a paid plan.

### Codex CLI

Codex reads skills from `.agents/skills` (project) and `~/.agents/skills` (user).

```bash
./install.sh codex             # to ~/.agents/skills/grow-coach
./install.sh codex --project   # to ./.agents/skills/grow-coach
```

Use it with `$grow-coach` or `/skills`, or let Codex pick it from the description.

If you prefer plain instructions, add a pointer to your `AGENTS.md`:

```bash
./install.sh rules-agents-md   # copies the skill to .agents/skills and appends a short section to ./AGENTS.md
```

Docs: [Codex skills](https://developers.openai.com/codex/skills), [AGENTS.md](https://developers.openai.com/codex/guides/agents-md).

### Cursor

Cursor reads skills from `.cursor/skills/`, `~/.cursor/skills/`, `.agents/skills/`, and `~/.agents/skills/`.

```bash
./install.sh cursor --project   # ./.cursor/skills/grow-coach
./install.sh cursor             # ~/.cursor/skills/grow-coach
```

**Fallback: an agent-requested rule.** This is a small `.mdc` file with a description and `alwaysApply: false` ("Apply Intelligently"). It tells the agent to read the skill.

```bash
./install.sh rules-cursor       # .agents/skills/grow-coach + .cursor/rules/grow-coach.mdc
```

Docs: [Agent skills](https://cursor.com/docs/context/skills), [Rules](https://cursor.com/docs/rules).

### GitHub Copilot

Copilot (VS Code agent mode, Copilot CLI, cloud agent) reads skills from `.github/skills`, `.claude/skills`, or `.agents/skills` (project), and `~/.copilot/skills` or `~/.agents/skills` (personal). Support depends on your IDE and version.

```bash
./install.sh copilot --project   # ./.github/skills/grow-coach
./install.sh copilot             # ~/.copilot/skills/grow-coach
```

**Fallback: a custom instructions file.** It is always on for matching files, so it is only a short pointer.

```bash
./install.sh rules-copilot       # .agents/skills/grow-coach + .github/instructions/grow-coach.instructions.md
```

Docs: [Agent skills](https://docs.github.com/en/copilot/concepts/agents/about-agent-skills), [Repository custom instructions](https://docs.github.com/en/copilot/how-tos/configure-custom-instructions/add-repository-instructions).

### Windsurf

Windsurf (now part of Devin Local) reads skills from `.agents/skills/` (project) and `~/.agents/skills/` (user). Older `.windsurf/skills/` also works.

```bash
./install.sh windsurf --project   # ./.agents/skills/grow-coach
```

**Fallback: a rule.** The rule uses `trigger: model_decision`, so the agent loads it when the description matches.

```bash
./install.sh rules-windsurf       # .agents/skills/grow-coach + .windsurf/rules/grow-coach.md
```

Docs: [Customizations (rules and skills)](https://docs.windsurf.com/windsurf/cascade/skills).

### Cline

Cline reads skills from `.cline/skills/` (project) and `~/.cline/skills/` (global).

```bash
./install.sh cline --project   # ./.cline/skills/grow-coach
./install.sh cline             # ~/.cline/skills/grow-coach
```

**Fallback: a rule** in `.clinerules/`. It has no frontmatter, so it is always on. It is a short pointer.

```bash
./install.sh rules-cline       # .agents/skills/grow-coach + .clinerules/grow-coach.md
```

Docs: [Skills](https://docs.cline.bot/customization/skills), [Rules](https://docs.cline.bot/customization/cline-rules).

### Aider

Aider has no skills. It reads files that you add to the chat. The script builds one file from the skill and all the references (about 118 KB, or roughly 30,000 tokens, so it uses a large part of the context):

```bash
./install.sh aider                       # writes ./grow-coach-conventions.md
aider --read grow-coach-conventions.md   # read-only, and cached if prompt caching is on
```

You can load it every time with `read: grow-coach-conventions.md` in `.aider.conf.yml`.
Aider is a coding tool. Its prompt may push the model to edit files. Tell it at the start: "This is a coaching chat. Do not edit files."
Docs: [Specifying coding conventions](https://aider.chat/docs/usage/conventions.html).

### Grok Bot

Give the agent the repo URL (`https://github.com/WildH0g/grow-coach`) or the `skills/grow-coach` folder, and ask it to install it as a user skill. Then ask for a coaching session.

### Any other harness

If it supports Agent Skills, copy `skills/grow-coach/` to its skills folder (often `.agents/skills/`). If it only supports plain instructions, copy the text of `skills/grow-coach/SKILL.md` and its `references/` into your instructions or custom prompt.

## Size of each file

Tokens are counted with the `tiktoken` encodings `o200k_base` and `cl100k_base`. Other models count differently, so read the numbers as a guide. Only `SKILL.md` loads at the start. A reference loads only when the router table in `SKILL.md` points to it.

| File | Words | Tokens (o200k_base) | Tokens (cl100k_base) |
|------|------:|------:|------:|
| `SKILL.md` (core) | 1,238 | 1,948 | 1,951 |
| `references/choosing-a-method.md` | 917 | 1,605 | 1,624 |
| `references/coaching-models.md` | 854 | 1,567 | 1,587 |
| `references/evidence.md` | 843 | 1,511 | 1,521 |
| `references/examples.md` | 849 | 1,190 | 1,194 |
| `references/grow-background.md` | 663 | 1,076 | 1,083 |
| `references/grow-question-bank.md` | 1,349 | 1,874 | 1,881 |
| `references/leadership-lens.md` | 548 | 858 | 859 |
| `references/listening-moves.md` | 1,262 | 1,851 | 1,854 |
| `references/pitfalls-and-scope.md` | 812 | 1,156 | 1,158 |
| `references/real-point.md` | 1,333 | 2,268 | 2,262 |
| `references/session-flow.md` | 1,297 | 2,168 | 2,149 |
| `references/session-prep-and-cycles.md` | 989 | 1,422 | 1,429 |
| `references/skill-map.md` | 762 | 2,273 | 2,251 |
| `references/sources.md` | 2,187 | 5,395 | 5,457 |
| `references/strategy-coaching.md` | 640 | 976 | 988 |
| `references/will-and-follow-through.md` | 821 | 1,247 | 1,254 |
| **All files** | 17,364 | 30,385 | 30,502 |
| **All references** | | 28,437 | 28,551 |

## Repository structure

```text
grow-coach/
├── skills/grow-coach/           # the skill (this folder is what you install)
│   ├── SKILL.md
│   ├── LICENSE
│   ├── NOTICE
│   ├── licenses/Apache-2.0.txt
│   └── references/
│       ├── session-flow.md
│       ├── listening-moves.md
│       ├── real-point.md
│       ├── strategy-coaching.md
│       ├── leadership-lens.md
│       ├── grow-question-bank.md
│       ├── skill-map.md
│       ├── will-and-follow-through.md
│       ├── pitfalls-and-scope.md
│       ├── session-prep-and-cycles.md
│       ├── grow-background.md
│       ├── coaching-models.md
│       ├── choosing-a-method.md
│       ├── evidence.md
│       ├── examples.md
│       └── sources.md
├── .claude-plugin/              # Claude Code plugin and marketplace manifests
│   ├── plugin.json
│   └── marketplace.json
├── adapters/                    # small pointer templates used by install.sh
├── examples/                    # three simulated coaching sessions (career, team lead, advice demand)
├── scripts/
│   ├── validate.sh              # checks the Agent Skills format, links, and citations
│   └── build-zip.sh             # builds dist/grow-coach.zip for Claude.ai
├── install.sh                   # install into a chosen harness
├── Makefile                     # make validate | zip | lint
├── CREDITS.md
├── SOURCES.md                   # full bibliography, dropped links, claims left out
├── NOTICE
├── licenses/Apache-2.0.txt
├── LICENSE
└── README.md
```

## Notes on accuracy

Agent harnesses change fast. The install paths above come from each vendor's documentation, read in December 2026. Please open an issue if one is out of date.

Less certain:

- **Cursor.** The skill folders are from Cursor's skills page. The rule format (`.mdc`, `description`, `alwaysApply: false`) is from its rules docs and several guides.
- **Windsurf.** Its docs now describe the "Devin Local" agent. The `.windsurf/rules` and `.windsurf/skills` paths are listed there as legacy paths that still load.
- **Cline.** Skills need a recent Cline version. Older versions may only have rules.
- **Copilot.** Skills are not in every IDE yet. The instruction file always applies to files that match `applyTo`.
- **Grok Bot.** Skill install by repo URL is not covered by a public doc that we could check.

## Credits and license

- Built on the skills in [grokbot-executive-coach](https://github.com/yanqingcheng/grokbot-executive-coach) by **Yanqing Cheng** (MIT). `grow-coach` consolidates her 23 original skills (merged into six local skills) into one, rewrites the links, removes platform-specific text, and makes the wording general.
- Version 1.2.0 folds in ideas from three more skills, each credited and licensed in [CREDITS.md](CREDITS.md): Jeffrey Tse (MIT), Andrew Luxem (MIT), and Muvon (Apache-2.0).
- Packaged for many harnesses by **Dmitry Kostyuk** ([@WildH0g](https://github.com/WildH0g)).
- GROW™ is a trademark of Performance Consultants. This project is independent and not endorsed by them. See the notice above and in [CREDITS.md](CREDITS.md).
- Source works credited by the original skills (Jon Berger, Eugene Gendlin, CFAR, Bruce Ecker, Malcolm Ocean) are listed in [CREDITS.md](CREDITS.md). None is reproduced.

Licensed under the [MIT License](LICENSE). Copyright (c) 2026 Yanqing Cheng and Dmitry Kostyuk. Material derived from Apache-2.0 sources is noted in [NOTICE](NOTICE).
