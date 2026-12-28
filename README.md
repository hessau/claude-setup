# My Claude setup

Everything needed to make Claude Code work the same way on another laptop, and where each part belongs.

| Kind | Applies to | Lives in | How it reaches a new laptop |
| --- | --- | --- | --- |
| **Global** | Every project | `~/.claude/` | `./install.sh` from this repository |
| **Account** | Every project | Your Claude account | Sign in to Claude with the same account |
| **Project** | One project | Inside that project's folder | Clone the project |
| **Built in** | Every project | Claude itself | Nothing to do |

## Set up a new laptop

1. Install Claude Code and sign in with the same Claude account.
2. Install `git`, `jq` and `bc`. The install script and the status line use them.
   - Mac: `brew install git jq bc`
   - Ubuntu or Debian: `sudo apt install git jq bc`
   - Fedora: `sudo dnf install git jq bc`
   - Arch: `sudo pacman -S git jq bc`
3. Clone this repository, open its folder, and run `./install.sh`
4. Start a new Claude session and type `/`. You should see `challenge-project` and `design-product`.
5. Look for `write-requirements` and `find-requirement-gaps` in the same list. If they are missing, run `./install.sh --with-account-skills`. Don't use that option when they are already there, or each will appear twice.
6. Clone your projects. Their own rules come with them.

The script keeps the settings already on that laptop, and saves a copy of any file it replaces in `~/.claude/backups/`.

## Global

### Skills: [`global/skills/`](global/skills)

| Skill | What it does | Use it when |
| --- | --- | --- |
| [`/challenge-project`](global/skills/challenge-project/SKILL.md) | Questions an idea, its tools, database and architecture. Records what was decided in `docs/product/decisions.md`. | You are starting something and want weak choices found early |
| [`/design-product`](global/skills/design-product/SKILL.md) | Leads the four agents below from idea to brief, design, architecture and code | You want to plan or build a product or a large feature |

### Agents: [`global/agents/`](global/agents)

`/design-product` runs them in this order. You can also ask for one by name.

| Agent | What it does | Writes |
| --- | --- | --- |
| [`product-manager`](global/agents/product-manager.md) | Defines the problem, scope and stories, and checks finished work | `docs/product/brief.md` |
| [`product-designer`](global/agents/product-designer.md) | Designs the flows and screens, with a clickable prototype | `docs/product/design.md`, `prototype.html` |
| [`software-architect`](global/agents/software-architect.md) | Chooses the technical approach and orders the tasks | `docs/product/architecture.md` |
| [`software-developer`](global/agents/software-developer.md) | Builds and tests one task at a time | Code and tests |

`design-product` needs all four agents, so install them together.

### Settings

- [`global/settings.json`](global/settings.json): uses Opus as the default model.
- [`global/statusline-command.sh`](global/statusline-command.sh): shows the folder, git branch, model and how full the context is. The install script adds it to your settings with the right path.

## Account

These two are stored in your Claude account. The files in [`account/skills/`](account/skills) are copies, kept as a backup.

| Skill | What it does | Use it when |
| --- | --- | --- |
| [`/write-requirements`](account/skills/write-requirements/SKILL.md) | Turns an idea, notes or code into `docs/product/brief.md` | You need requirements written or updated |
| [`/find-requirement-gaps`](account/skills/find-requirement-gaps/SKILL.md) | Reports what is missing, unclear or contradictory, and saves `requirements-review.md` | You have requirements and want them checked before building |

Connectors such as Gmail, Google Drive and Spotify also belong to the account. Check them in Claude's settings after signing in.

**How the skills fit together:** `/challenge-project` → `/write-requirements` → `/find-requirement-gaps` → `/design-product`. Each one works alone too.

## Project

Don't copy these into `~/.claude/`, or one project's rules will apply to all of them.

| What | Where | What it is for |
| --- | --- | --- |
| Project guide | `CLAUDE.md`, `AGENTS.md` | Rules, commands and structure. `CLAUDE.md` can load the other with the line `@AGENTS.md`. |
| Project settings and hooks | `.claude/settings.json` | Shared through git |
| Personal project settings | `.claude/settings.local.json` | This laptop only. Keep it out of git. |
| Project skills and agents | `.claude/skills/`, `.claude/agents/` | Skills only that project needs |

### SpendSense

There are no SpendSense-only skills. It has these rules and tools:

| Part | What it has | How to get it |
| --- | --- | --- |
| `SpendSense` (frontend) | Guides, and a hook that runs `scripts/verify` before Claude finishes | Clone `spend-sense-web` as `SpendSense`, then run `./scripts/setup-hooks` |
| `SpendSenseApi` (backend) | A guide and check scripts | Clone `spend-sense-api` as `SpendSenseApi`, then run `./scripts/setup-hooks` |
| `SpendSenseMeta` (the folder around both) | A shared guide, plans, and `tools/claude-github` | **Copy it yourself.** It is not in git. |
| Claude's GitHub app | Lets Claude work on GitHub as itself | Generate a new private key on the app's GitHub page, then run `tools/claude-github/setup` |

The API repository may still contain `discovery`, `planning` and `implementation` in `.agents/skills/`. They are old. Its `docs/PLANS.md` replaces them.

## Built in

Skills such as `docx`, `pdf`, `pptx`, `xlsx`, `deep-research`, `skill-creator`, `code-review`, `simplify`, `security-review`, `loop` and `init` come from Anthropic. They are not copied here, because Claude keeps them up to date.

## Never put these here

Private keys, tokens, passwords, `.env` files, `~/.claude.json`, or the `projects`, `sessions` and `history.jsonl` items from `~/.claude/`. They hold sign-in details or private conversations.

## Keep it up to date

- **Changed a skill here:** commit and push, then run `git pull` and `./install.sh` on the other laptop.
- **Changed a skill in `~/.claude/`:** copy it back into `global/`, then commit and push. The script only copies from this repository to the laptop.
- **Changed an account skill:** the account has the real version. Update the copy here.
- **Deleted a skill:** delete it on each laptop too. The script never deletes anything.
