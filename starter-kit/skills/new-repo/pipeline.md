# The pipeline: jobs, not one fixed set of tools

A pipeline is the few automatic checks that keep a project's code tidy, tested and free of leaked passwords. Which programs do each job depends on the machine and the language, so they're picked at setup, by looking at what the machine already has, and picked again whenever a task needs something new or a tool won't work on that machine. What stays the same everywhere is the **jobs** and their **names**.

## The jobs

Every project has these, under these names, whatever tools run them. Agents' instructions, the git hooks and CI call the names, never the tools, so a tool can be swapped without touching anything else.

| job | what it does | run when |
|---|---|---|
| `fmt [files]` | rewrites files into the language's standard layout (all files if none are named; files it doesn't handle are skipped, not errors, because agents call it on every file they edit) | after each edit |
| `lint [files]` | finds likely mistakes without running the code (same rules for files) | after each edit |
| `test` | runs the tests, and fails if coverage is under the project's floor | after each change |
| `check` | the fast gate: format check (no rewriting), lint, test; no network | before each commit and merge (the git hooks) and in CI |
| `audit` | scans for passwords, keys and tokens in the changes and the history | before each commit and in CI |
| `doctor` | says whether the machine is ready to work on the project; `doctor --fix` installs or sets up what is missing, after the owner says yes to any install | at setup, and whenever something seems broken |

Then two places that run them automatically:

- **Git hooks** in the project's `.githooks/` folder, turned on with `git config core.hooksPath .githooks` (`doctor --fix` does that). Never skip them with `--no-verify`.
  - **`pre-commit`** refuses a commit made straight on `main` (every change goes on a branch first), then runs `check` and `audit` and stops the commit if either fails. Finishing a merge on `main` is allowed, with the checks.
  - **`pre-merge-commit`** runs `check` and `audit` again when a branch is merged into `main`, so what lands on `main` is checked even without a code host. Git runs it only for real merge commits, so set `git config merge.ff false`, plus `git config pull.ff only` so that pulling `main` still just catches up (`doctor --fix` sets both). Merge with `git merge --no-edit <branch>`, which skips the editor. The guard is a helper, not a wall: a rebase or cherry-pick on `main` slips past it, and CI is still the gate that counts.
- **CI** on the code host: the same `check` and `audit` on a clean machine for every pull request. It's the one gate that no agent and no machine setup can skip, so it's the one that counts.

## Picking tools for a job

At setup, and again whenever a task needs something new or a tool breaks:

1. **Look at the machine:** the operating system and shell, which language runtimes and package managers are there, and whether git and a code host account are set up.
2. **Prefer, in order:** what the project already uses; the language's own standard tool; what is already installed; the fewest new installs. Any installs need the owner's yes.
3. **Use a well-known tool for each job,** not a home-made script that does the same thing. Glue that only calls tools (a hook, a `doctor`) is fine.
4. **Write the choice down** in `TOOLS.md`, at the top of the project: the job, the tool and its version, the machine it was picked on, and one line on why. A later change goes through a pull request like any other, with the reason in it.

```markdown
# Tools

| job | tool and version | picked on | why |
|---|---|---|---|
| fmt | <tool> | <date, machine> | <one line> |
| lint | | | |
| test and coverage (floor <n> %) | | | |
| secret scan | | | |
| task runner | | | |
| CI | | | |
```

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
| Arduino and other boards (C++) | clang-format | `arduino-cli compile` with warnings on, cppcheck | logic moved out of the sketch, tested on the computer (PlatformIO's native tests, which need PlatformIO, so Python, and a C++ compiler on the computer); what needs the board is tried by hand and noted in the pull request |

**Code you didn't write** (example code that came with a board or library, a vendored library): keep it in its own folder, leave it out of fmt and lint, and check only what you change or add.

**Secret scan:** gitleaks (one program, any language), or detect-secrets where Python is already set up.

**Where the jobs live (the task runner):** whatever fits the project and machine. A few options:

- **The language's own scripts:** `package.json` scripts (`npm run check`), a `Makefile` (`make check`; needs make, which Windows lacks by default).
- **A tool manager with tasks**, such as mise (`mise run check`): it also installs the right tool versions on Linux, macOS and Windows, which helps when the project is worked on from more than one machine.
- **A `scripts/` folder** with one small script per job, when nothing else is wanted.

**Installing tools:** the system's package manager (winget or scoop on Windows, Homebrew on macOS, the distribution's on Linux), the language's own (pip or uv, npm, cargo, go install), or a tool manager such as mise. Pin versions somewhere in the project (a lockfile or a tools file), so every machine and CI run the same ones.

**CI:** GitHub Actions on GitHub, GitLab CI on GitLab. With no code host yet, the git hooks are the gate; add CI when the project goes online.

## Machines that already run checks

Some machines run these jobs by themselves, for example an agent setup whose own hooks format and lint each edited file and run `check` when the agent stops. On such a machine:

- **Keep the job names it calls and the runner it calls them with** (for example `mise run fmt <file>`, `mise run lint <file>`, `mise run check`), so its hooks keep working with the project. If the project would rather use another runner (npm scripts, make), add a thin config for the machine's runner that maps the same names onto it.
- **Don't add agent hooks to the project** that run the same jobs again: every edit would be checked twice. Agent hooks are optional anyway; the git hooks and CI are the gates.
- **The git hooks stay**, because they run at commit and merge time, which the agent's hooks don't cover.

## When a tool can't be installed

Sometimes a machine can't install a tool (a blocked download site, no admin rights). A missing task runner isn't this case: pick another runner from the options above (a `scripts/` folder needs nothing installed). For a tool that does a job:

- **Fail closed by default:** the git hooks stop the commit and say what is missing and how to fix it.
- **An opt-in fallback** may run what it can with tools that are available, but only when asked for (for example an environment variable set for that session), it prints **DEGRADED** for everything it skipped, and a degraded run never counts as green: CI must pass before merging. With no code host there's no CI to fall back on, so the gap stays open: say what isn't being checked (an agent team logs it under Outages in its state file), and the owner decides whether to keep working until the tool can be installed.

## Worked example: Python with mise and uv

`examples/python-mise-uv/` is a complete small project with every job wired up: mise for tools and tasks (`mise.toml`), uv for Python packages (`pyproject.toml`, `uv.lock`), ruff, pytest with an 80 % coverage floor, gitleaks, a `doctor` in plain Python with its own tests, the git hooks (with the opt-in `ALLOW_NO_MISE=1` fallback), and a GitHub Actions workflow. Copy it as the starting point for a Python project on a machine where mise works, or read it as a pattern for another stack. Where mise won't install, don't live on the fallback: move the tasks from `mise.toml` into a `scripts/` folder or a Makefile, point the hooks at those, and drop doctor's mise step. Its `README.md` says how to use it.
