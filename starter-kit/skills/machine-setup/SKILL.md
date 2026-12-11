---
name: machine-setup
description: Use when someone needs their computer ready to write or run code (git, a programming language, a package manager, a board's tools), or before a script or project, to see what a machine already has. Looks first, installs only what is missing and only with the owner's yes, and handles a machine with no developer tools at all.
---

<!-- Change this file where it came from (its repository), not in an installed copy. -->

# Getting the computer ready

Guide the owner as `../start-here/guiding.md` says. Say first: "I'll look at what your computer already has, so we install as little as possible. Nothing gets installed without your yes."

## Look

Find out, as far as the pick needs (started alone: all of it), by running harmless commands yourself (version checks, `where` or `command -v`), not by asking:

- the operating system and the shell you are running in;
- whether **git** is installed and has a name and email set;
- which **languages** are there (Python, Node.js, Go, .NET, Rust, ...), and which **package managers** (winget or scoop on Windows, Homebrew on macOS, the distribution's on Linux, plus pip or uv, npm, cargo ...);
- any **task runner or tool manager** (make, mise, just);
- whether the **GitHub CLI** (`gh`) or another code host's tool is installed and signed in;
- for hardware, the board's tools (an IDE or command-line tool such as `arduino-cli`) and whether the board shows up when plugged in.

Tell the owner in a few lines what you found.

## Pick a language, if the work needs one

If they've already said, or their code or board decides it, use that. For a small script, the shell the machine already has (PowerShell on Windows, bash or zsh on macOS and Linux) is often enough and needs nothing installed. Otherwise suggest a language the machine already has that suits the work (often Python or JavaScript), and ask.

## Install only what's missing

Say what each missing program is for in a sentence, and who installs it:

- **you,** with the owner's yes, through the machine's package manager; or
- **the owner,** from the program's own download page, when there is no package manager or the install needs their password.

What a pick needs:

| pick | needs |
|---|---|
| a small script | the machine's own shell, or a language |
| a project with tests, or a code team | git and a language; the checks' tools come later, in `new-repo` |
| code for a board | the above, plus the board's tool and core; to test its logic on the computer, PlatformIO (which needs Python) and a C++ compiler |
| a document team | nothing |

**A machine with no developer tools** is a normal start. If the owner can't or won't install anything now, say plainly what that means for their pick, and what still works:

- a small script can usually use the machine's own shell; a bigger one, or a project, waits until there's a language (and git, for a project);
- an existing app, or an app with a small automation, needs nothing installed;
- an agent team that works in documents needs nothing, and a code team can start in documents and move to code once git is in (`../agent-team/SKILL.md`).

When you're done, say in one line what's ready ("git and Python are installed and set up").
