---
name: existing-code
description: Use when working in code you did not write or that predates the standards (legacy modules, other people's or agents' code), especially when it is messy, untested or inconsistent.
---

<!-- Managed in jeottesen/claude-workspace (repos/claude-workspace); ~/.claude/skills links here. Edit in a worktree and open a PR, which the owner approves; never edit the live copy. -->

# Working in existing code

Real codebases are imperfect, and so were the people and agents who wrote them. Work within the project's tools, conventions and structure; don't force the standards on it wholesale.

- Code you write meets the standards, even when the surrounding code doesn't. Agents copy what they see: don't let your change imitate the mess.
- Refactor freely within the code you touch (rename, extract, simplify, add types and tests) when it makes your change cleaner.
- Bigger refactors (across modules, public APIs, restructuring, new tooling) need the owner's OK. Suggest one briefly, with its payoff, only when it would really help.
- Pre-existing tool errors in a file you touch: fix those within your change; report the rest instead of rewriting the file.
- Before deleting anything as dead: check tasks, docs, tests and frozen scripts, not just a name grep (a census once marked 3 of 8 live files as dead). Rename to `*.suspected.dead` first if unsure.
- How debt builds up: quick scripts that grew, no standards so agents matched existing code, a large artifact cache, untested code of unclear use. When you see the start of that pattern, say so.
