# Claude workspace files

The project-agnostic Claude Code files for the owner's devbox: the instructions and skills every session loads, whatever repository it works in. Nothing here is specific to one project.

| file | live path | what |
|---|---|---|
| `workspace-CLAUDE.md` | `/home/claude/workspace/CLAUDE.md` | workspace instructions: repos and worktrees, tools, the heavy-job gate, sharing, owner preferences |
| `skills/<name>/` | `~/.claude/skills/<name>/` | personal skills: `claude-docs`, `code-quality`, `existing-code`, `planned-clear`, `project-setup`, `supervising`, `testing` |
| `starter-kit/` | its five skills link to `~/.claude/skills/` | the starter kit: a public-ready, generic kit that asks what someone needs, offers the options that fit, easiest first, and sets up only that, from an app to a tested project or an agent team, with a beginner README. Publish this folder on its own, not this repo's history |

Not here: `/etc/claude-code/CLAUDE.md` (the devbox admin's rules, the owner's), `~/.claude/settings.json` (permissions), `~/.claude/skills/synced/` (synced from claude.ai), and session memory.

**Who changes what:** the CTO and HR own these files, as they own the team documents (owner, 2026-12-11). How they run it (the team's process): every change goes through a PR, one of them writes it, the other reviews it, the team's reviewer also reviews any change to how code is written, and the CTO merges. The owner merges nothing he hasn't asked to. The repo was started on 2026-12-07 with the files as they were live that day; the live files are still the originals, not linked to this repo yet.

**Setup:** `mise run doctor --fix` installs the tools and git hooks; `mise run link` symlinks the live paths to this checkout (`--dry-run` shows the plan first; the mapping is `links.manifest`).
