---
name: code-quality
description: Use when writing new code, reviewing code (yours or an agent's), or deciding how to structure, name, type or comment it, in any language.
---

<!-- Managed in jeottesen/claude-workspace (repos/claude-workspace); ~/.claude/skills links here. Edit in a worktree and open a PR, which the owner approves; never edit the live copy. -->

# Code quality

## Shape

- Follow the language's community style guide and idioms, in its paradigm; don't force OOP onto functional code or the reverse. Patterns only when they fit; simpler wins ties.
- Precise names, small focused functions, low coupling, explicit types at boundaries, no magic values.
- Make illegal states unrepresentable where the type system allows. Avoid `Any`/`dynamic`/unchecked casts; if unavoidable, isolate and justify in a comment.
- Handle errors explicitly; never swallow them. Validate input at system boundaries.

## Three layers, one job each

- Doc comments say what (public APIs, the doc generator's format, concise so generated docs stay searchable).
- Inline comments say why (intent, constraints, what was tried and rejected).
- Code says how.
- No separate notes or decision docs: reasoning goes in comments and commit messages (`rg`, `git log -S`, `git blame` recover it).

## Smells to fix in code you touch

Duplication, long parameter lists (a function taking 20 parameters was one project's worst), deep nesting, god modules, dead code. How far to go in code you did not write: `existing-code`.

## Suppressions

Never blanket `noqa` / `type: ignore` / `eslint-disable` / `#pragma warning disable`. A suppression is targeted to one rule on one line, with a comment saying why.

## Libraries first

Parsing, dates, retries, HTTP, CLI args, validation, config, serialization, crypto, concurrency: use a library, preferably one already in the dependency tree. Hand-roll only if trivial or nothing good exists, and say why in a comment. (One project wrote its own airflow solver and optimiser before switching to OpenLB and Optuna.)
