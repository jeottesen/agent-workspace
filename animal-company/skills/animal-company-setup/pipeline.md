# The pipeline: jobs, not one fixed set of tools

A pipeline is the few automatic checks that keep a project's code tidy, tested and free of leaked passwords. Which programs do each job depends on the machine and the language, so the team picks them at setup, by looking at what the machine already has, and picks again whenever a task needs something new or a tool won't work on that machine. What stays the same everywhere is the **jobs** and their **names**.

## The jobs

Every project has these, under these names, whatever tools run them. Agents' instructions, the git hook and CI call the names, never the tools, so a tool can be swapped without touching anything else.

| job | what it does | run when |
|---|---|---|
| `fmt [files]` | rewrites files into the language's standard layout (all files if none are named; files it doesn't handle are skipped, not errors, because agents call it on every file they edit) | after each edit |
| `lint [files]` | finds likely mistakes without running the code (same rules for files) | after each edit |
| `test` | runs the tests, and fails if coverage is under the project's floor | after each change |
| `check` | the fast gate: format check (no rewriting), lint, test; no network | before each commit (the git hook) and in CI |
| `audit` | scans for passwords, keys and tokens in the changes and the history | before each commit and in CI |
| `doctor` | says whether the machine is ready to work on the project; `doctor --fix` installs or sets up what is missing, after the owner says yes to any install | at setup, and whenever something seems broken |

Then two places that run them automatically:

- **A git pre-commit hook** in the project (`.githooks/pre-commit`, turned on with `git config core.hooksPath .githooks`; `doctor --fix` does that). It runs `check` and `audit`, and stops the commit if either fails. Never skip it with `--no-verify`.
- **CI** on the code host: the same `check` and `audit` on a clean machine for every pull request. It's the one gate that no agent and no machine setup can skip, so it's the one that counts.

## Picking tools for a job

At setup, and again whenever a task needs something new or a tool breaks:

1. **Look at the machine:** the operating system and shell, which language runtimes and package managers are there, and whether git and a code host account are set up.
2. **Prefer, in order:** what the project already uses; the language's own standard tool; what is already installed; the fewest new installs. Any installs need the owner's yes.
3. **Use a well-known tool for each job,** not a home-made script that does the same thing. Glue that only calls tools (a hook, a `doctor`) is fine.
4. **Write the choice down** in `team/tools.md`: the job, the tool and its version, the machine it was picked on, and one line on why. A choice made during a task goes in that task's pull request too.

## Options by language

Common, well-supported choices, not the only ones. Most languages ship their own formatter and test runner; use those first.

| language | fmt | lint | test and coverage |
|---|---|---|---|
| Python | ruff format (or black) | ruff check | pytest with pytest-cov |
| JavaScript / TypeScript | prettier (or biome) | eslint (or biome) | vitest or jest, with their coverage option |
| Go | gofmt | go vet, golangci-lint | go test -cover |
| Rust | cargo fmt | cargo clippy | cargo test, cargo-llvm-cov |
| C# / .NET | dotnet format | the compiler's analyzers, warnings as errors | dotnet test with coverlet |
| Shell scripts | shfmt | shellcheck | bats |

**Secret scan:** gitleaks (one program, any language), or detect-secrets where Python is already set up.

**Where the jobs live (the task runner):** whatever fits the project and machine. A few options:

- **The language's own scripts:** `package.json` scripts (`npm run check`), a `Makefile` (`make check`; needs make, which Windows lacks by default).
- **A tool manager with tasks**, such as mise (`mise run check`): it also installs the right tool versions on Linux, macOS and Windows, which helps when the team works on more than one machine.
- **A `scripts/` folder** with one small script per job, when nothing else is wanted.

**Installing tools:** the system's package manager (winget or scoop on Windows, Homebrew on macOS, the distribution's on Linux), the language's own (pip or uv, npm, cargo, go install), or a tool manager such as mise. Pin versions somewhere in the project (a lockfile or a tools file), so every machine and CI run the same ones.

**CI:** GitHub Actions on GitHub, GitLab CI on GitLab. With no code host yet, the git hook is the gate; add CI when the project goes online.

## Machines that already run checks

Some machines run these jobs by themselves, for example an agent setup whose own hooks format and lint each edited file and run `check` when the agent stops. On such a machine:

- **Keep the job names it calls and the runner it calls them with** (for example `mise run fmt <file>`, `mise run lint <file>`, `mise run check`), so its hooks keep working with the project. If the project would rather use another runner (npm scripts, make), add a thin config for the machine's runner that maps the same names onto it.
- **Don't add agent hooks to the project** that run the same jobs again: every edit would be checked twice. Agent hooks are optional anyway; the git hook and CI are the gates.
- **The git hook stays**, because it runs at commit time, which the agent's hooks don't cover.

## When a tool can't be installed

Sometimes a machine can't install a tool (a blocked download site, no admin rights). Then:

- **Fail closed by default:** the git hook stops the commit and says what is missing and how to fix it.
- **An opt-in fallback** may run what it can with tools that are available, but only when asked for (for example an environment variable set for that session), it prints **DEGRADED** for everything it skipped, and a degraded run never counts as green: CI must pass before merging.

## Worked example: Python with mise and uv

`examples/python-mise-uv/` is a complete small project with every job wired up: mise for tools and tasks (`mise.toml`), uv for Python packages (`pyproject.toml`, `uv.lock`), ruff, pytest with an 80 % coverage floor, gitleaks, a `doctor` in plain Python with its own tests, the git hook (with the opt-in `ALLOW_NO_MISE=1` fallback), and a GitHub Actions workflow. Copy it as the starting point for a Python project on a machine where mise works, or read it as a pattern for another stack. Its `README.md` says how to use it.
