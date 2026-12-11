"""Tests for scripts/on_python_files.py. The 'tool' is a line of Python that exits with the
number of paths it was given, so each test can see which paths reached it."""

import sys

from on_python_files import main, python_paths

COUNT_ARGS = [sys.executable, "-c", "import sys; sys.exit(len(sys.argv) - 1)"]


def test_keeps_python_files_and_folders(tmp_path):
    paths = ["a.py", "b.pyi", "n.ipynb", "c.md", ".githooks/pre-commit", str(tmp_path)]
    assert python_paths(paths) == ["a.py", "b.pyi", "n.ipynb", str(tmp_path)]


def test_runs_on_the_whole_project_when_no_paths_are_given():
    assert main([*COUNT_ARGS, "--"]) == 0


def test_passes_only_the_python_files():
    assert main([*COUNT_ARGS, "--", "a.py", "notes.md", "b.py"]) == 2


def test_skips_the_tool_when_no_file_is_python():
    assert main([*COUNT_ARGS, "--", ".githooks/pre-commit", ".github/workflows/check.yml"]) == 0


def test_needs_the_separator(capsys):
    assert main(["ruff", "format"]) == 2
    assert "usage" in capsys.readouterr().out
