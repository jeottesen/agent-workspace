"""Keeps the git hook's fallback in step with the check task in mise.toml."""

import tomllib
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def test_hook_fallback_runs_the_same_commands_as_the_check_task():
    tasks = tomllib.loads((ROOT / "mise.toml").read_text(encoding="utf-8"))["tasks"]
    hook = (ROOT / ".githooks" / "pre-commit").read_text(encoding="utf-8")
    for command in tasks["check"]["run"]:
        assert command in hook, f"the hook's fallback is missing: {command}"
