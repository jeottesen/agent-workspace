---
name: code-quality
description: Use when writing new code, reviewing code (yours or an agent's), or deciding how to structure, name, type or comment it, in any language.
---

<!-- Change this file where it came from (its repository), not in an installed copy. -->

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

## Libraries first (a hard step)

Plumbing (parsing, dates, retries, HTTP, CLI args, validation, config, serialization, crypto, concurrency): use a library, preferably one already in the dependency tree.

**Before you write any non-trivial algorithm, look for a library first.** That means a solver, optimiser or search strategy, mesher, geometry or distance kernel, path finder, interpolation or other numerical method, parser, or a scheduler or queue. A few lines of textbook formula you are assembling is not an algorithm; a loop that iterates to an answer is.

- **Search before you code.** The language's package index and the field's standard tools, starting with what the project already depends on. Five minutes of search beats a week of debugging your own solver.
- **Record it in the PR** under "Libraries considered": each library you looked at and why it doesn't fit (missing feature, licence, too slow on a stated case, can't express the constraint). "Avoids a dependency" is not a reason on its own: adding a well-known library is cheap; maintaining your own numerical code isn't. Put the one-line reason in a comment at the code too.
- **No record, no merge.** A reviewer who finds a home-made algorithm without that record sends it back, however good the code is.
- **Prototypes too.** A prototype that won't be merged records it in its draft PR or, with no PR, in its task notes, and its result isn't accepted as evidence until the record is there. Throwaway code copies into the real thing more often than anyone plans, and a prototype that answers a question with a home-made method answers a different question.

This list is the one place the trigger lives; other files say "a non-trivial algorithm (`code-quality`)" and point here.

Why: one project wrote its own lattice-Boltzmann airflow solver and optimiser before switching to OpenLB and Optuna. The home-made solver wasn't very good, and nobody had asked whether a library did the job.
