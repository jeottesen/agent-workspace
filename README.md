# agent-workspace

Skills and workspace instructions for AI coding agents, and a starter kit for running a small team of agents on a longer project. Everything is plain Markdown in the open [Agent Skills](https://agentskills.io/specification) format (a folder with a `SKILL.md`), so it works with any agent that reads skills, such as OpenCode, Codex and Claude Code.

These are the files my own agents load every session, whatever repository they work in. Take what helps.

## What's here

| path | what |
|---|---|
| `starter-kit/` | **Start here if you're new.** Skills that get a computer ready, set up a code project with tests and checks, and set up and run a small agent team with you as product owner. Its own [README](starter-kit/README.md) walks you through it. |
| `skills/` | Coding standards as skills: `code-quality` (including "look for a library before writing an algorithm"), `existing-code`, `testing`, `project-setup`, `supervising` (running agents cheaply), `planned-clear` (clearing a long session on purpose), and `claude-docs` (Claude apps only). |
| `workspace-AGENTS.md` | The instructions my agents load on every machine: worktrees, installing tools, sharing results, my preferences. An example to adapt, not to use as is: it assumes mise and GitHub, and the preferences are mine. Rules for one machine (network, limits, heavy jobs) stay with that machine's setup, not here. |
| `.claude-plugin/` | Claude only: the plugin (`plugin.json`) and its marketplace (`marketplace.json`). The plugin loads every skill in `skills/` and `starter-kit/skills/`, so Claude apps and Claude Code can install them from this repository. |
| `scripts/link.sh`, `links.manifest` | Symlink each live file to a checkout of this repo, so an edit goes through a pull request instead of drifting on one machine. |

## Using the skills

Copy a skill's folder (for example `skills/testing/`) into a folder your agent reads skills from, link this checkout as below, or, in Claude, install them as a plugin (also below). Where each agent looks, from its docs in December 2026:

| agent | your skills (all projects) | one project's skills | instructions file |
|---|---|---|---|
| OpenCode | `~/.config/opencode/skills`, `~/.agents/skills`, `~/.claude/skills` | `.opencode/skills`, `.agents/skills`, `.claude/skills` | `AGENTS.md` (falls back to `CLAUDE.md`) |
| Codex | `~/.agents/skills` | `.agents/skills` | `~/.codex/AGENTS.md`, then `AGENTS.md` in the repo's own folders |
| Claude Code | `~/.claude/skills` | `.claude/skills` | `CLAUDE.md`; reads `AGENTS.md` only where there is no `CLAUDE.md` |

`~/.agents/skills` covers OpenCode and Codex. Claude Code still needs its own skills folder and file name, and Codex reads no instructions above the repo, so the link script adds those where each tool is installed.

## Linking a checkout

```sh
scripts/link.sh --dry-run   # show the plan, change nothing
scripts/link.sh             # link
scripts/link.sh --check     # exit 1 unless every link is in place
```

With [mise](https://mise.jdx.dev), `mise run link` does the same. The script links the workspace instructions to `~/workspace/AGENTS.md` and each skill to `~/.agents/skills/<name>`; where `~/.claude` exists it also links `~/workspace/CLAUDE.md` and `~/.claude/skills/<name>`, and where `~/.codex` exists, `~/.codex/AGENTS.md`. Set `AGENT_WORKSPACE_DIR`, `AGENTS_HOME`, `CLAUDE_HOME` or `CODEX_HOME` to use other folders.

**Before you link, edit `links.manifest`:** drop or replace the `workspace-AGENTS.md` lines, or my instructions and preferences become yours (with `~/.codex`, for every Codex session). Keep the skill lines you want.

The script never overwrites: a live file that differs from the repo, or a link that points somewhere else, stops the whole run and shows why, and an identical copy is moved to `~/.local/state/agent-workspace/backups/` before it is replaced by a link.

## Installing in Claude as a plugin

This repository is its own plugin marketplace with one plugin, `agent-workspace`, that holds every skill here. It isn't in Anthropic's public plugin directory: you add it by the repository's name. From Anthropic's docs, December 2026:

- **Claude apps (Cowork and Claude Code in the desktop app):** open Customize, then Plugins, choose Add marketplace and enter `jeottesen/agent-workspace`. Then install `agent-workspace` from it.
- **Claude Code in a terminal:** run `claude plugin marketplace add jeottesen/agent-workspace`, then `claude plugin install agent-workspace@agent-workspace`.

The skills then show as `agent-workspace:testing` and so on. Claude Code doesn't update a marketplace like this one by itself: run `claude plugin marketplace update agent-workspace` to get changes, or turn on auto-update for it under `/plugin`, then Marketplaces.

If you also run the link script for another agent, keep it out of Claude's folders, or Claude loads every skill twice: `CLAUDE_HOME=/nonexistent scripts/link.sh` skips everything it would link for Claude.

## Working on this repo

`mise run doctor --fix` installs the tools (bats, jq, shellcheck, shfmt, markdownlint, gitleaks) and sets the git hooks. `mise run check` formats, lints and runs the tests, which also check every skill's front matter against the Agent Skills rules and the slips that strict YAML parsers reject; the pre-commit hook also runs the secret scan (`mise run audit`).

Changes go through pull requests. My agent team maintains these files: its CTO and HR agents write and review each change, its reviewer checks anything about how code is written, and I decide what merges.

## License

[MIT](LICENSE): use, copy and change anything here, as long as the license notice stays with it.
