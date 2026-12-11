---
name: new-repo
description: Use when someone wants a new code project set up properly, or existing code (their own, or example code that came with a board or library) turned into one, with git, tests and automatic checks (format, lint, tests with coverage, secret scan), picked to suit their machine and language, and optionally put on a code host such as GitHub with CI.
---

<!-- Change this file where it came from (its repository), not in an installed copy. -->

# A new project with tests and checks

This needs git and a language on the machine; if either is missing, do `../machine-setup/SKILL.md` first. Do the work yourself and show what changed; nothing is installed, and nothing created in the owner's accounts, without their yes. If the owner is new to git or tests, offer once to explain each new idea in two sentences (a commit is a saved snapshot with a note on what changed; a test runs a piece of the code and checks the answer; CI runs the same checks on the code host for every pull request), and stop offering whatever they decline.

Files next to this one: `pipeline.md` (the checks as jobs, how to pick a tool for each, common options per language, and how they fit a machine that already runs checks of its own) and `examples/python-mise-uv/` (one complete, tested example).

If you don't know yet, ask what the project is for, in a line (it heads `AGENTS.md`), and its language (default: what their code is in, or one the machine has). The sections below are what to cover, not a script.

## Pick the tools for each check

Say: "Every project gets a few automatic checks that catch mistakes. I'll pick programs for them that suit your computer."

Use `pipeline.md`. For each job, propose one tool with one plain sentence on why, and list what it would install. Ask for one yes to the whole list, install, and write the choices in `TOOLS.md` at the top of the project (the template is in `pipeline.md`). If something can't be installed, say so plainly and pick another option; `pipeline.md` says how a fallback must behave.

For a Python project where mise installs, `examples/python-mise-uv/` already does all of this: offer it as the default, copy it as the starting point, then add its `TOOLS.md` and `AGENTS.md` (below).

## Turn the folder into a git repository

Say: "Next I'll turn this folder into a git repository, so every version of every file is kept," name the folder, and wait for their yes. Use the folder you were started in if it's empty or holds the owner's code; otherwise ask where. If their code lives somewhere else (a download, an IDE's project folder), copy it in and leave the original alone. Then:

1. `git init -b main`, and if git's name and email are missing, ask what to use and set them for this repository only (any name and email work locally; before the first push to a code host, offer the host's private no-reply address).
2. Write a `.gitignore` for the language, with `/team/` in it, so a team's notes never land on `main`.
3. Add the jobs, a `doctor`, the git hooks (in `.githooks/`), `TOOLS.md` and an `AGENTS.md` (below), and make the first commit on `main`.
4. Run `doctor --fix`, which turns the hooks on (`git config core.hooksPath .githooks`) and sets `git config merge.ff false` and `git config pull.ff only`. Turning them on after the first commit means the first commit doesn't need tests that don't exist yet.

Tell them in one line that `doctor --fix` is the command to run whenever something seems broken.

`AGENTS.md` tells any coding agent how to work in the project. Agents that read a different file name get a one-line pointer to it (for example a `CLAUDE.md` containing `@AGENTS.md`).

```markdown
# <project name>

<one line: what it's for>

- After editing a file: `<fmt command> <file>` and `<lint command> <file>`.
- Before committing: `<check command>` (the git hooks run it too). Never use `--no-verify`.
- Every change goes on its own branch; the hooks refuse commits straight on `main`.
- Tools and why we picked them: `TOOLS.md`. Something broken? `<doctor command> --fix`.
```

## Tests, and the checks at work

Say: "Now a tiny piece of code with tests, so you can see the checks catch a mistake." The checks run at four moments: after each edit the agent runs `fmt <file>` and `lint <file>`; before each commit git runs `check` and `audit`, and a failure stops the commit; before each merge into `main` git runs them again; and on each pull request the code host runs the same checks. The `pre-commit` hook also refuses commits made straight on `main`, so every change goes on a branch first (`pipeline.md` has the details).

Write one small piece of code with its tests on a branch (`git switch -c first-code`): a small piece of the owner's own, or a stand-in. For board code, test logic that runs on the computer (`pipeline.md`). Run `check` with the owner watching, and show the green result. Then, unless they already know tests, break one on purpose, show it fail, and put it back: seeing a red check once makes the rest make sense. Commit, then merge it into `main` (`git switch main`, `git merge --no-edit first-code`, `git branch -d first-code`) so the owner sees the checks run again.

## Put it online, if the owner wants a code host

Ask whether they'd like the project online on a code host such as GitHub (default: not yet). Ask even if they said to skip questions, because it creates something in their account. If yes: they create an account themselves if they need one; you create an empty repository (private is a fine default), connect it, push `main`, and add the CI workflow for the chosen jobs on a branch, as the project's first pull request. Show the check running there, then merge it. Optional, and the owner's call: make the check required, so nothing can merge while it is red. Without a code host, the git hooks are the gate and work stays on local branches.

## Day to day

Tell the owner, in two or three lines, how a change goes from here: a branch, small commits with tests, the checks, a merge into `main` (with a pull request, if there's a code host). If they want help working on it later, open an agent in the folder and say what they'd like; `AGENTS.md` tells it how. If it grows into a longer project with several parts, `../agent-team/SKILL.md` adds a team that keeps track of them.

## Git, the few commands that matter

| to | run |
|---|---|
| start a change from the latest `main` | `git switch main`, `git pull` (with a code host), `git switch -c <name>` |
| see what changed | `git status`, `git diff` |
| save a step | `git add <files>`, `git commit -m "<what and why>"` |
| share the branch | `git push -u origin <name>` |
| catch up with `main` during a long change | `git switch main`, `git pull`, `git switch <name>`, `git merge --no-edit main` |
| merge a finished branch, with no code host | `git switch main`, `git merge --no-edit <name>`, `git branch -d <name>` |

Never rewrite history that is already pushed (no `git push --force` on a shared branch), and never delete a lock file git left behind while another git command may be running.
