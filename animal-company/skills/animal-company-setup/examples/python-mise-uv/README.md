# Example project: Python with mise and uv

A tiny Python project with the whole pipeline wired up. Copy this folder (hidden files too) to start a Python project, then replace `src/hello.py` and its test with your own code.

## Set up

1. Install [mise](https://mise.jdx.dev) and git.
2. In this folder: `mise run doctor --fix`. It makes the folder a git repository (with a `main` branch) if it isn't one, installs Python, uv and gitleaks at the versions in `mise.toml`, installs the packages in `uv.lock`, and turns on the git hook. If mise asks whether to trust this folder's config, say yes: it's your file. If it says a tool is missing, run `mise install` once and try again.
3. `mise run check` should end green.

## The jobs

| command | what it does |
|---|---|
| `mise run fmt [files]` | format with ruff (files that aren't Python are skipped) |
| `mise run lint [files]` | lint with ruff (same) |
| `mise run test` | pytest, failing under 80 % coverage (`pyproject.toml`) |
| `mise run check` | format check, lint and tests: the git hook runs this before each commit |
| `mise run audit` | gitleaks: passwords and keys in staged changes and in the history |
| `mise run doctor [--fix]` | is this folder ready to work on? `--fix` sets up what is missing |

`.github/workflows/check.yml` runs `check` and `audit` on GitHub for every pull request and every push to `main`.

## No mise on this machine?

The git hook stops every commit while mise is missing. To commit anyway, set `ALLOW_NO_MISE=1` for that commit (in bash or zsh: `ALLOW_NO_MISE=1 git commit`; in PowerShell: `$env:ALLOW_NO_MISE=1; git commit`, then `Remove-Item Env:ALLOW_NO_MISE`): the hook then runs the same checks with uv only, skips the secret scan if gitleaks isn't installed, and prints DEGRADED for whatever it skipped. A degraded run doesn't count as green: CI must pass before merging.
