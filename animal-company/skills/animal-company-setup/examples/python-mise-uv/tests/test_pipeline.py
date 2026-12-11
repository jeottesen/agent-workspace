"""Keeps the git hooks in step with mise.toml, and checks that they guard main."""

import os
import shutil
import subprocess
import tomllib
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
HOOKS = ROOT / ".githooks"


def test_hook_fallback_runs_the_same_commands_as_the_check_task():
    tasks = tomllib.loads((ROOT / "mise.toml").read_text(encoding="utf-8"))["tasks"]
    checks = (HOOKS / "run-checks").read_text(encoding="utf-8")
    for command in tasks["check"]["run"]:
        assert command in checks, f"the hook's fallback is missing: {command}"


def test_both_hooks_run_the_shared_checks():
    for hook in ("pre-commit", "pre-merge-commit"):
        assert "sh .githooks/run-checks" in (HOOKS / hook).read_text(encoding="utf-8")


def git(repo: Path, *args: str) -> subprocess.CompletedProcess[str]:
    """Run git in `repo`, ignoring the GIT_* settings git passes to a hook that runs these tests."""
    clean = {k: v for k, v in os.environ.items() if not k.startswith("GIT_")}
    return subprocess.run(
        ["git", "-C", str(repo), *args], capture_output=True, text=True, check=False, env=clean
    )


IDENTITY = (
    "-c",
    "user.name=Test",
    "-c",
    "user.email=test@example.com",
    "-c",
    "commit.gpgsign=false",
)


def project_with_hooks(repo: Path, checks: str) -> None:
    """A new repository with this project's hooks, and `checks` standing in for run-checks."""
    git(repo, "init", "-q", "-b", "main")
    shutil.copytree(HOOKS, repo / ".githooks")
    (repo / ".githooks" / "run-checks").write_text(checks, encoding="utf-8", newline="\n")
    git(repo, "config", "core.hooksPath", ".githooks")
    git(repo, "config", "merge.ff", "false")


def test_pre_commit_refuses_commits_straight_on_main_after_the_first(tmp_path):
    project_with_hooks(tmp_path, "exit 0\n")  # checks that pass: this is about the guard alone

    first = git(tmp_path, *IDENTITY, "commit", "-q", "--allow-empty", "-m", "first")
    assert first.returncode == 0, "the very first commit is allowed on main"
    on_main = git(tmp_path, *IDENTITY, "commit", "-q", "--allow-empty", "-m", "on main")
    assert on_main.returncode != 0
    assert "Make a branch first" in on_main.stderr  # git shows hook output on stderr

    git(tmp_path, "switch", "-q", "-c", "work")
    on_branch = git(tmp_path, *IDENTITY, "commit", "-q", "--allow-empty", "-m", "on a branch")
    assert on_branch.returncode == 0


def test_a_merge_into_main_runs_the_checks(tmp_path):
    project_with_hooks(tmp_path, "exit 0\n")
    git(tmp_path, *IDENTITY, "commit", "-q", "--allow-empty", "-m", "first")
    git(tmp_path, "switch", "-q", "-c", "work")
    git(tmp_path, *IDENTITY, "commit", "-q", "--allow-empty", "-m", "work")
    git(tmp_path, "switch", "-q", "main")
    (tmp_path / ".githooks" / "run-checks").write_text("exit 1\n", encoding="utf-8", newline="\n")

    merge = git(tmp_path, *IDENTITY, "merge", "-q", "--no-edit", "work")
    assert merge.returncode != 0, "failing checks stop the merge"


def test_finishing_a_conflicted_merge_on_main_is_allowed(tmp_path):
    project_with_hooks(tmp_path, "exit 0\n")
    note = tmp_path / "note.txt"
    note.write_text("first\n", encoding="utf-8")
    git(tmp_path, "add", "note.txt")
    git(tmp_path, *IDENTITY, "commit", "-q", "-m", "first")
    git(tmp_path, "switch", "-q", "-c", "work")
    note.write_text("from work\n", encoding="utf-8")
    git(tmp_path, *IDENTITY, "commit", "-q", "-am", "work")
    git(tmp_path, "switch", "-q", "-c", "other", "main")
    note.write_text("from other\n", encoding="utf-8")
    git(tmp_path, *IDENTITY, "commit", "-q", "-am", "other")
    git(tmp_path, "switch", "-q", "main")
    git(tmp_path, *IDENTITY, "merge", "-q", "--no-edit", "work")
    assert git(tmp_path, *IDENTITY, "merge", "-q", "--no-edit", "other").returncode != 0, (
        "a conflict"
    )

    note.write_text("both\n", encoding="utf-8")
    git(tmp_path, "add", "note.txt")
    finish = git(tmp_path, *IDENTITY, "commit", "-q", "--no-edit")
    assert finish.returncode == 0, finish.stderr
