"""Check that this project is set up to work on; with --fix, set up what is missing.

Run it as `mise run doctor` (check only) or `mise run doctor --fix`. It uses only Python's
standard library, so it runs before the project's packages are installed.
"""

import subprocess
import sys
from collections.abc import Callable, Sequence
from dataclasses import dataclass

Runner = Callable[[Sequence[str], str | None], bool]


@dataclass(frozen=True)
class Step:
    """One thing the project needs: a command that checks it and a command that fixes it."""

    what: str
    check: Sequence[str]
    fix: Sequence[str]
    expect: str | None = None  # when set, the check must also print exactly this


STEPS = (
    Step(
        "this folder is a git repository",
        ["git", "rev-parse", "--git-dir"],
        ["git", "init", "-b", "main"],
    ),
    # `mise ls --missing` succeeds either way and lists what is missing, so expect no output.
    Step(
        "the tools in mise.toml are installed", ["mise", "ls", "--missing"], ["mise", "install"], ""
    ),
    Step(
        "the packages match uv.lock",
        ["uv", "sync", "--locked", "--check"],
        ["uv", "sync", "--locked"],
    ),
    Step(
        "git runs the checks before each commit",
        ["git", "config", "--get", "core.hooksPath"],
        ["git", "config", "core.hooksPath", ".githooks"],
        ".githooks",
    ),
    # Git runs the pre-merge-commit hook only for real merge commits, so never fast-forward.
    Step(
        "merges into main make a merge commit, so git checks them",
        ["git", "config", "--get", "merge.ff"],
        ["git", "config", "merge.ff", "false"],
        "false",
    ),
    # With merge.ff false, a plain `git pull` would make merge commits too; this keeps it simple.
    Step(
        "pulling only catches up, never merges",
        ["git", "config", "--get", "pull.ff"],
        ["git", "config", "pull.ff", "only"],
        "only",
    ),
)


def run_quietly(command: Sequence[str], expect: str | None = None) -> bool:
    """Run a command without showing its output; True when it succeeded (and printed `expect`)."""
    try:
        result = subprocess.run(command, capture_output=True, text=True, check=False)
    except FileNotFoundError:  # the program itself isn't installed
        return False
    if result.returncode != 0:
        return False
    return expect is None or result.stdout.strip() == expect


def doctor(steps: Sequence[Step], fix: bool, run: Runner = run_quietly) -> int:
    """Check each step, fix it if asked, print one line per step; return the number of problems."""
    problems = 0
    for step in steps:
        if run(step.check, step.expect):
            status = "ok"
        elif fix and run(step.fix, None) and run(step.check, step.expect):
            status = "FIXED"
        else:
            status = "PROBLEM"
            problems += 1
        hint = f" (fix: {' '.join(step.fix)})" if status == "PROBLEM" else ""
        print(f"{status:<8} {step.what}{hint}")
    if problems:
        print(f"{problems} problem(s). Run: mise run doctor --fix")
    return problems


def main(argv: Sequence[str]) -> int:
    """Command-line entry point: `--fix` repairs, anything else is an error."""
    unknown = [arg for arg in argv if arg != "--fix"]
    if unknown:
        print(f"doctor: unknown option(s) {unknown}; the only option is --fix")
        return 2
    return 1 if doctor(STEPS, fix="--fix" in argv) else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
