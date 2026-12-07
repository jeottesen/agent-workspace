---
name: project-setup
description: Use when starting a new project, adding missing tooling to an existing one (formatter, linter, type checker, tests, coverage, docs, audit, hooks, mise tasks), or setting up containers or CI for a repo.
---

<!-- Managed in jeottesen/claude-workspace (repos/claude-workspace); ~/.claude/skills links here. Edit in a worktree and open a PR, which the owner approves; never edit the live copy. -->

# Project setup

Separate the generic starter kit (below) from the repo's own problem space. Copy the kit; design the rest.

## Starter kit (every project)

- Pin runtimes and tools in `mise.toml`; dependencies in the ecosystem's manifest with a lockfile.
- Formatter; linter enforcing type safety, naming and complexity (cyclomatic/cognitive, function length, nesting); type checker at its strictest practical setting (e.g. pyright strict, C# nullable + warnings as errors); test runner with coverage; doc generator to gitignored `docs/api/`; dependency audit and secret scanning.
- mise tasks (the hooks' contract): `fmt [paths]`, `lint [paths]` (operate on the given files, all if none; exit 0 on files they don't handle), `check` (fmt, lint, types, tests; fast, offline), `test`, `docs`, `audit` (network; pre-commit, not check).
- One setup command: `mise run doctor --fix` checks and repairs tools, environments, hooks, images. README and CLAUDE.md say only that; no step lists. Task help lives in the task files (`#USAGE`, `mise run <task> --help`).
- Local CI: `.githooks/pre-commit` runs check + audit (`mise run hooks` once per clone). Real CI, if any, runs the same tasks, inside the toolchain image rather than nesting podman.

## Existing projects with gaps

- Suggest the missing pieces with their payoff; don't retrofit unasked.
- Warning-first: new rules go in a separate config (e.g. `ruff.debt.toml`, `pyrightconfig.strict.json`); a `debt` task prints their counts (so CLAUDE.md carries no numbers that rot); promote a rule when its count reaches 0. Never raise a threshold to make a count go down.

## Environments

- Default: a mise/uv venv. Use a container only for a real reason (native libraries the host can't install, e.g. CadQuery's libGL; resource limits), and write that reason down.
- Containers: one Containerfile with targets; toolchain built into the image (no copied libs, host trees or symlinks); pass lowercase `http_proxy` build args too (apt ignores HTTP_PROXY); stamp what an image was built with so `make` doesn't say "up to date" after it changed.

## What bit us before

- A watchdog living outside the repo broke fresh clones and CI: everything a repo needs lives in the repo.
- Tests and real runs sharing one results directory polluted each other: tests get an isolated root.
- Gitignored but required inputs failed silently: every input has a producer and fails loudly, naming the command that makes it.
- `find_spec` said a package was present when its native library was missing: check by importing.
- An ignore pattern (`.coverage*`) hid a config file (`.coveragerc`).
- A state or notes file with no owner and no check goes stale (see `code-quality`: reasons live in comments and commits).
- Rehearse a clean clone (tools hidden, network off) before trusting CI.

## Process

- Refactoring tools worth trying: rope/jedi extract-function, a characterization-test loop (Feathers), Fowler's catalogue.
