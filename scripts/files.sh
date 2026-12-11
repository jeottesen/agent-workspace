#!/usr/bin/env bash
# Sourced by the mise tasks: sort file arguments into the kinds this repo handles.
# With no arguments, every tracked or untracked-but-not-ignored file is considered.
# Sets SH_FILES (shell scripts, bats tests, hooks) and MD_FILES (Markdown).

classify_files() {
  local -a files=("$@")
  if ((${#files[@]} == 0)); then
    mapfile -t files < <(git ls-files --cached --others --exclude-standard)
  fi
  SH_FILES=()
  MD_FILES=()
  local file
  for file in "${files[@]}"; do
    [[ -f $file ]] || continue
    case $file in
      *.md) MD_FILES+=("$file") ;;
      *.sh | *.bats) SH_FILES+=("$file") ;;
      .githooks/* | */.githooks/* | mise-tasks/*) SH_FILES+=("$file") ;;
      *) ;; # other file types are not ours to format or lint
    esac
  done
}
