# Weather Log

Reads the home weather station's CSV exports, stores the readings and draws a chart for each day.

Run by an agent team: read `team/rules.md` before anything else, then your card in `team/members/` and your task.
The `team/` folder is the `team` branch, checked out here and ignored by `main`. If it's missing: `git worktree add team team`. Commit the team's notes from inside `team/`.
How the team works day to day: the `team-work` skill.

- After editing a file: `mise run fmt <file>` and `mise run lint <file>`.
- Before committing: `mise run check` (the git hooks run it too). Never use `--no-verify`.
- Every change goes on its own branch; the hooks refuse commits straight on `main`.
- Tools and why we picked them: `TOOLS.md`. Something broken? `mise run doctor --fix`.
