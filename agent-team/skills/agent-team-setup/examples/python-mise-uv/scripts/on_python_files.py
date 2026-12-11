"""Run a tool on the Python files among the given paths; skip the rest.

`python scripts/on_python_files.py ruff format -- a.py notes.md` runs `ruff format a.py`.
With no paths after `--` the tool runs on the whole project, and folders are passed on as they
are (the tool finds the Python files inside). This lets `mise run fmt <file>` be called on any
file an agent edits, as the job contract asks, without ruff failing on a YAML or shell file.
"""

import subprocess
import sys
from collections.abc import Sequence
from pathlib import Path

PYTHON_SUFFIXES = (".py", ".pyi", ".ipynb")  # ruff handles notebooks too


def python_paths(paths: Sequence[str]) -> list[str]:
    """Keep the folders and the Python files (notebooks included) among `paths`."""
    return [path for path in paths if path.endswith(PYTHON_SUFFIXES) or Path(path).is_dir()]


def main(argv: Sequence[str]) -> int:
    """Split `tool ... -- paths ...`, run the tool on the Python paths, return its exit code."""
    if "--" not in argv:
        print("usage: on_python_files.py <tool and options> -- [paths]")
        return 2
    split = list(argv).index("--")
    tool, paths = list(argv[:split]), list(argv[split + 1 :])
    if not paths:
        return subprocess.run(tool, check=False).returncode
    kept = python_paths(paths)
    if not kept:
        return 0  # nothing here for this tool
    return subprocess.run(tool + kept, check=False).returncode


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
