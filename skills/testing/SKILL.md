---
name: testing
description: Use when adding or changing behaviour, fixing a bug, writing or reviewing tests, or deciding what tests a change needs, at which pyramid level, and with what test data and dependencies.
---

<!-- Managed in jeottesen/claude-workspace (repos/claude-workspace); ~/.claude/skills links here. Edit in a worktree and open a PR, which the owner approves; never edit the live copy. -->

# Testing

- Test first where practical. Every behaviour change gets tests; every bug fix gets a regression test FIRST, which fails before the fix.
- Test behaviour, not implementation: a refactor that keeps behaviour keeps the tests green.
- Tests are code: same standards (names, small functions, no magic values).
- Before refactoring untested code, pin it with a characterization test (record today's output, e.g. a golden file), then move in small steps. Regenerate a golden only when the change is meant to move it, and say so in the commit.
- Tests get their own isolated data and results roots; never write into the real tree. A killed test run must not leave files behind.
- Scripts count too, unless truly throwaway (those go in a scratch folder, not the repo). Exploratory or picture-only scripts may skip coverage but stay clean.
- Coverage is a warning-first target; raise it by testing what you touch, never by testing trivia.
- Run the fast suite after every edit; the full one before finishing.
- **Levels, test data and dependencies:** read `pyramid.md` (next to this file) before designing tests or reviewing test code: which level a test belongs on, what it may depend on, fixtures and provenance, a temp root per run, skips with reasons, tolerances with sources, and the reviewers' smell list. Tests never read shared caches, artifact roots or downloads.
