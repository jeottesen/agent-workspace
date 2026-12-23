# Workspace

> Linked from the agent-workspace repo: change it there by PR, not here.

These instructions work on any machine. What a machine allows (network, resource limits, heavy jobs, where scratch files go) is in that machine's own instructions, if it has any, and those win over this file.

- `<workspace>` below is the workspace root, `~/workspace` unless `AGENT_WORKSPACE_DIR` says otherwise (the folder that holds `repos/` and `worktrees/`); paths without a leading `/` are relative to it.
- Repositories live in `repos/<name>/`. If one isn't there, `git clone` it into `repos/`.
- Don't edit `repos/<name>/` directly. For each task, work in a worktree named after it: `git -C repos/<name> worktree add ../../worktrees/<name>-<branch> -b <branch>`. Reuse an existing worktree to continue earlier work, and remove it when the user says the task is finished.
- Keep repos current with `git -C repos/<name> pull --ff-only`: the first time you touch a repo in a session, and again whenever the user says something changed upstream (pushed, merged, a PR landed). New worktrees branch from the updated default branch. If it can't fast-forward, say so.
- Push to a branch and open a pull request with `gh pr create`. Never push to the default branch.
- Code you only want to read or try (third-party repos, untrusted downloads) goes in your scratchpad (your tool's temp dir), never in `repos/` or `worktrees/`. The scratchpad can be cleared at any time, so keep nothing there that you need later.
- Never put scratch files in `repos/`, `worktrees/` or the workspace root.

# Installing tools

- A missing CLI tool or runtime: install it to user space yourself before asking (no `brew`, `apt` or `sudo`). Prefer `mise` (`github:`, `aqua:`, `ubi:` backends), then `uv` or `npm` inside the project (venv, `node_modules`), not globally.
- Record tools in the project's `mise.toml` with `mise use <tool>` in the project directory (not `-g`). If a tool you expect is missing, run `mise install` there first.

# Sharing with the user

- Reports, reviews and documents that belong to a project go where that project keeps them (its docs folder, issues, PR descriptions), and you give the user the GitHub link. A local file path only opens on desktop; a GitHub link opens on the phone too.
- Work for an agent caller (a review or report for the session that spawned you) goes back in your report, not as a link.
- A document with no home in a repo: answer in chat, and where your tool has a shared document service (for example Claude Docs), offer one in a line. Make one only when the user asks, and load its skill first if there is one (`claude-docs`).

# Owner preferences

Defaults learned over many sessions, with their reasons. Use judgment; they are not gates.

- **Credit.** The agents wrote the code under the owner's direction: never credit the owner with writing it. It is a matter of accuracy, and the owner asked for it.
- **Tone.** Plain, honest and light; the project's silly-but-fun voice is welcome. No hype. Claim nothing beyond the evidence: if nothing was printed, say so; a skipped or failed check is reported as plainly as a success.
- **Remarks are input, not requirements.** When the owner mentions an angle, a number or an approach in passing (often from reading online), it is input for whoever owns the topic, who decides and adjusts it as tests come in. A requirement is only what the owner calls one; don't cite a remark as "the owner's rule".
- **Percentages** are written "5 %", never "per cent" (it reads as pennies).
- **Ask first** before destructive git and publishing. Heavy jobs (sims, searches) follow the machine's rules, or the repo's where those are stricter; an approved plan counts as asking. Small reversible steps the owner already approved: just do them and report.
- **Commits** follow the repo's `committing` skill where there is one (hooks on, no force push, never delete an `index.lock`). Elsewhere, the same habits.
- **Cost.** The owner's weekly usage is a real limit. Wait on commands in a background shell, and start an agent only for work that needs judgment or a lot of reading (the `supervising` skill has the numbers).
- **Long sessions.** Clearing a long-lived session on purpose is usually worth it once its context reaches roughly 300k tokens, because long contexts, not agent start-ups, drive most of the cost; hand over and revive with the `planned-clear` skill. Agents often can't read the usage meter, so estimate work in % of the week and ask the owner for readings.
