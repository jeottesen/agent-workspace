# Claude workspace files

The project-agnostic Claude Code files for the owner's devbox: the instructions and skills every session loads, whatever repository it works in. Nothing here is specific to one project.

| file | live path | what |
|---|---|---|
| `workspace-CLAUDE.md` | `/home/claude/workspace/CLAUDE.md` | workspace instructions: repos and worktrees, tools, the heavy-job gate, sharing, owner preferences |
| `skills/<name>/` | `~/.claude/skills/<name>/` | personal skills: `animal-company`, `claude-docs`, `code-quality`, `existing-code`, `planned-clear`, `project-setup`, `supervising`, `testing` |

Not here: `/etc/claude-code/CLAUDE.md` (the devbox admin's rules, the owner's), `~/.claude/settings.json` (permissions), `~/.claude/skills/synced/` (synced from claude.ai), and session memory.

**Who changes what:** the CTO and HR maintain these files; every change goes through a PR and the owner approves it. The repo was started on 2026-12-07 with the files as they were live that day; the live files are still the originals, not linked to this repo yet.

**Setup:** `mise run doctor --fix` installs the tools and git hooks; `mise run link` symlinks the live paths to this checkout (`--dry-run` shows the plan first; the mapping is `links.manifest`).
