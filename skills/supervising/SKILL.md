---
name: supervising
description: Use when the owner asks you to coordinate or supervise agents ("supervisor pattern", "send out small and mid-size agents"), or for any multi-step docs, refactor, review or clean-up job where agents should do the work and you review. Also use whenever you are about to run something slow yourself.
---

<!-- Change this file where it came from (its repository), not in an installed copy. -->

# Supervising agents

You plan, brief, review and decide; agents do the work. The owner wants the chat free, and the weekly usage is a real limit, so pick the cheapest way to get a thing done.

## Waiting vs delegating

- **Slow commands** (commit hooks, check runs, builds, exports, big greps): run them as a background shell (for example Claude Code's `run_in_background`) and wait for the notification. This costs almost nothing. Never claim a result before it arrives.
- **An agent** only when the work needs judgment or a lot of reading. Starting one costs about 65k tokens (measured in Claude Code), so a 10-second command is never worth it.
- **Within a task, resume the same agent** (your tool's message-a-running-agent call with its id or name) for rework and after a usage-limit stop: it keeps its context and skips the start-up cost. **For a new task, start a fresh agent** from its card (if it has one) and the task brief: a continued agent's context only grows, and long contexts cost more than start-ups (the 664k and 529k contexts in one project's third phase, 2026-12-07). Replace an agent with a fresh one once its context passes the clear size in the `planned-clear` skill, at a pushed point.

## Who does what

Model tiers, smallest to largest: on Claude, Haiku, Sonnet and Opus; on other providers, their small, mid-size and largest models.

| work | agent |
|---|---|
| reading git history, inventories, mechanical edits (renames, link fixes, deletions), commits through the repo's `committing` skill | small |
| technical docs, code changes, picture code, describing pictures, merges with conflicts | mid-size |
| personal narrative and storytelling (e.g. a history page in the owner's voice) | largest, fresh context |
| briefs, outlines, review against the owner's words, final consistency pass, decisions | you |

## Briefs

- Agents start cold. Write one brief file in the scratchpad (audience, tone, banned items, sources, the owner's words verbatim) and point every agent at it; add the task-specific part in the prompt.
- Give exact paths, the worktree, what not to touch, and the shape of the reply (counts, paths, at most N lines).
- Repo skills apply to agents too: tell an agent which to load and which NOT to (a house style can fight a narrative brief).
- State the intent, not the method, when the method is not the point: an example list in a brief gets read as the whole list.
- Never pass the owner's raw draft as the template: use it for facts and priorities, not wording or structure.
- Session-management tools (archive, interrupt, create or message a session) act on live sessions, and with no id they act on the caller's own: a small-model agent once nearly archived its supervisor's session that way (2026-12-05; the owner denied it; the cause, possibly the brief's "keep old comments as history", is a guess). Keep them out of a subagent's reach where you can (a tool allowlist is a lock, a brief is only a hint). Where you can't, a brief for a non-session task usually just says "stay in the repo and GitHub; session tools aren't part of this job". And watch for brief words that sound like tool names ("archive", "close", "history"): say what you mean instead ("leave old comments as they are").

## Review

- Read diffs and the agent's report, not whole files; spot-check numbers against their source.
- Verify claims with git (`git status`, `git diff --stat`, `git ls-tree -r HEAD | wc -l`) before relaying them; reports have been wrong (a "deleted" folder that was intact).
- **Library-first check** on every code review (`code-quality`): a non-trivial algorithm (the list in `code-quality`) without a "Libraries considered" record goes back, and a prototype's result without one isn't accepted as evidence. In a brief that asks for such code, name the libraries to try first where you know them.
- Fix small things with one asserting edit; send larger fixes back to the same agent (resume it, as above) with specific instructions.
- Commits go through the repo's `committing` skill where a repo has one. The owner's general preferences (tone, credit, asking first) are in the workspace instructions (`AGENTS.md`).
