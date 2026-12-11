---
name: machine-setup
description: Use when someone needs their computer ready for a coding project (git, a programming language, a package manager, a board's tools), or before new-repo, to see what a machine already has. Looks first, and installs only what is missing, with the owner's yes.
---

<!-- Change this file where it came from (its repository), not in an installed copy. -->

# Getting the computer ready

Say first: "I'll look at what your computer already has, so we install as little as possible. Nothing gets installed without your yes."

## Look

Find out by running harmless commands yourself (version checks, `where` or `command -v`), not by asking:

- the operating system and the shell you are running in;
- whether **git** is installed and has a name and email set;
- which **languages** are there (Python, Node.js, Go, .NET, Rust, ...), and which **package managers** (winget or scoop on Windows, Homebrew on macOS, the distribution's on Linux, plus pip or uv, npm, cargo ...);
- any **task runner or tool manager** (make, mise, just);
- whether the **GitHub CLI** (`gh`) or another code host's tool is installed and signed in;
- for hardware, the board's tools (an IDE or a command-line tool such as `arduino-cli`) and whether the board shows up when plugged in.

Tell the owner in a few lines what you found.

## Pick a language

If they've already said, or their code or board decides it, use that. Otherwise suggest one the machine already has that suits the work (often Python or JavaScript), and ask.

## Install only what's missing

A coding project needs git and a language; the checks' tools come later, in `../new-repo/SKILL.md`. Code for a board also needs the board's tool and core, and, to test its logic on the computer, PlatformIO (which needs Python) and a C++ compiler.

Say what each missing program is for in a sentence, and who installs it:

- **you,** with the owner's yes, through the machine's package manager; or
- **the owner,** from the program's own download page, when there is no package manager or the install needs their password.

If something can't be installed now, say plainly what waits on it. When you're done, say in one line what's ready ("git and Python are installed and set up").
