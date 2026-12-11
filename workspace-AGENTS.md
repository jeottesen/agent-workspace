# Workspace

> Linked from the agent-workspace repo: change it there by PR, not here.

This is a session on the owner's own VM, not a hosted cloud session, so tools that only hosted sessions have (adding repos, sending files to the chat, the cloud sandbox) don't exist here.

- `<workspace>` below is the workspace root, `~/workspace` unless `AGENT_WORKSPACE_DIR` says otherwise (the folder that holds `repos/` and `worktrees/`); paths without a leading `/` are relative to it.
- Repositories live in `repos/<name>/`. If one isn't there, `git clone` it into `repos/`.
- Don't edit `repos/<name>/` directly. For each task, work in a worktree named after it: `git -C repos/<name> worktree add ../../worktrees/<name>-<branch> -b <branch>`. Reuse an existing worktree to continue earlier work, and remove it when the user says the task is finished.
- Keep repos current with `git -C repos/<name> pull --ff-only`: the first time you touch a repo in a session, and again whenever the user says something changed upstream (pushed, merged, a PR landed). New worktrees branch from the updated default branch. If it can't fast-forward, say so.
- Push to a branch and open a pull request with `gh pr create`. Never push to the default branch.
- Code you only want to read or try (third-party repos, untrusted downloads) goes in your scratchpad directory, never in `repos/` or `worktrees/`. Only `worktrees/` is trusted for `mise` tasks and the quality hooks, and the scratchpad is cleared when the container resets.
- **Scratchpad vs `.scratch/`:** your scratchpad (your tool's temp dir) lives inside the agent's container, so the host's podman can't see it: `podman run -v <scratchpad path>` fails with `statfs ... no such file or directory`. `<workspace>` is a host bind mount at the same path, so containers can mount anything under it. Use the scratchpad by default (throwaway clones, extracted files, probes). Things the podman client sends or fetches itself also work from it: `podman build` contexts and `podman cp`. Only what a container must mount with `-v` goes in the shared `<workspace>/.scratch/`, and only inside a folder named after your session ID, or a fresh UUID if your tool shows none (`.scratch/<session-id>/`), so that sessions never collide. Remove that folder when the task is done and leave other sessions' folders alone. Never put scratch files in `repos/`, `worktrees/` or the workspace root.

# Installing tools

- A missing CLI tool or runtime: install it to user space yourself before asking (no `brew`, `apt` or `sudo`). Prefer `mise` (`github:`, `aqua:`, `ubi:` backends), then `uv` or `npm` inside the project (venv, `node_modules`), not globally.
- Only the workspace and `~/.claude` survive a container restart. Record tools in the project's `mise.toml` with `mise use <tool>` in the project directory (not `-g`). If a tool you expect is missing, run `mise install` there first.
- Heavy native, CAD/CFD or CUDA stacks go in sibling Podman containers (limits and recipes: the machine admin's rules file, on this VM `/etc/claude-code/CLAUDE.md`).
- If an install fails on a blocked host, stop and name the host.

# Heavy jobs: run gate and job log

Every session on this machine shares one CPU and one GPU, so solver runs, searches, CAD builds over a few minutes and other heavy jobs go through this gate. The container limits, core pairs and memory budget are in the machine admin's rules file; this gate only decides who goes first.

- **Labels.** Each heavy job is a container with `--label overkill.holds.<r>=1` for EVERY resource it uses (`gpu`, `cpu-0-1`, `cpu-2-3`; a GPU job also holds its core pair), plus `--label overkill.resource=<its main resource: gpu if it uses the GPU, else its core pair> --label overkill.session=<team or session name> --label overkill.job=<job name>`. A label key holds one value, which is why each held resource gets its own `holds` key.
- **Gate.** Check and start under one lock, so two sessions can't take the same resource: `flock <workspace>/.jobs/gate.lock sh -c '<check> && podman run -d ...'`. The check, for each resource the job needs: no running container holds it (`podman ps --filter label=overkill.holds.<r> -q` and, for jobs labelled before the `holds` labels, `podman ps --filter label=overkill.resource=<r> -q` are both empty), the limits in the machine admin's rules file hold with the jobs already running, and at least 20 GB of disk stays free after the job's expected output (sim runs have filled the disk before). If the resource is busy, wait or queue the job in your plan; never stop, pause or touch another session's job.
- **Job log.** When a job ends (in its `podman wait` trigger, or in recovery), append one JSON line to `<workspace>/.jobs/jobs.jsonl`: `ts_start`, `ts_end` (UTC), `session`, `job`, `resource`, `queue_wait_s`, `wall_s`, `peak_ram_mb`, `peak_vram_mb` (GPU jobs), `disk_written_mb`, `result` (`ok`, `failed`, `killed`, `oom`) and `note`. Read it to estimate a job before planning it.
- **Approval.** A run inside a plan the owner approved needs no further OK. A run outside a plan needs a job-log entry and a note in the session's tracking issue or PR. Ask the owner first only for a GPU job over an hour or a job that would leave less than 20 GB of disk free.
- A repo's own rules can be stricter (for example "ask before sims"); a project prompt the owner wrote can relax them for its task.

# Sharing with the user

- Reports, reviews and documents that belong to a project go where that project keeps them (its docs folder, issues, PR descriptions), and you give the user the GitHub link. A local file path only opens on desktop; a GitHub link opens on the phone too.
- Work for an agent caller (a review or report for the session that spawned you) goes back in your report, not as a link.
- A document with no home in a repo: answer in chat, and where your tool has a shared document service (for example Claude Docs), offer one in a line. Make one only when the user asks, and load its skill first if there is one (`claude-docs`).
- Sessions here are on the owner's VM: sending files to the chat and attachments aren't available.

# Owner preferences

Defaults learned over many sessions, with their reasons. Use judgment; they are not gates.

- **Credit.** The agents wrote the code under the owner's direction: never credit the owner with writing it. It is a matter of accuracy, and the owner asked for it.
- **Tone.** Plain, honest and light; the project's silly-but-fun voice is welcome. No hype. Claim nothing beyond the evidence: if nothing was printed, say so; a skipped or failed check is reported as plainly as a success.
- **Remarks are input, not requirements.** When the owner mentions an angle, a number or an approach in passing (often from reading online), it is input for whoever owns the topic, who decides and adjusts it as tests come in. A requirement is only what the owner calls one; don't cite a remark as "the owner's rule".
- **Percentages** are written "5 %", never "per cent" (it reads as pennies).
- **Ask first** before destructive git and publishing. Sims and searches follow the run gate below (an approved plan counts), or the repo's stricter rule. Small reversible steps the owner already approved: just do them and report.
- **Commits** follow the repo's `committing` skill where there is one (hooks on, no force push, never delete an `index.lock`). Elsewhere, the same habits.
- **Cost.** The owner's weekly usage is a real limit. Wait on commands in a background shell, and start an agent only for work that needs judgment or a lot of reading (the `supervising` skill has the numbers).
- **Long sessions.** Clearing a long-lived session on purpose is usually worth it once its context reaches roughly 300k tokens, because long contexts, not agent start-ups, drive most of the cost; hand over and revive with the `planned-clear` skill. Agents often can't read the usage meter, so estimate work in % of the week and ask the owner for readings.
