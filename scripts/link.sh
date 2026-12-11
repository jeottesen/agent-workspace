#!/usr/bin/env bash
#
# Make each live agent file a symlink into this repo (see links.manifest).
#
# Bash, not Python: the job is ln/mv/diff on a handful of paths, the repo has no
# other code, and bash needs no environment (no venv, no lockfile) on a fresh
# machine. shellcheck + shfmt + bats keep it honest.
#
# Usage: link.sh [--dry-run | --check]
#   (none)     plan every path first; if none drifted, apply the plan
#   --dry-run  print the plan, change nothing
#   --check    exit 1 unless every live path is already the right symlink
#
# Environment (all optional; tests point these at temp dirs):
#   AGENT_WORKSPACE_REPO  checkout to link to (default: parent of this script's dir)
#   AGENT_WORKSPACE_DIR   live workspace dir (default ~/workspace)
#   AGENTS_HOME           shared agent config dir, read by OpenCode and Codex (default ~/.agents)
#   CLAUDE_HOME           Claude Code's config dir (default ~/.claude)
#   CODEX_HOME            Codex's config dir (default ~/.codex)
#   AGENT_WORKSPACE_BACKUPS  where replaced copies go (default ~/.local/state/agent-workspace/backups)
set -euo pipefail

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
REPO=${AGENT_WORKSPACE_REPO:-$(dirname "$SCRIPT_DIR")}
WORKSPACE_DIR=${AGENT_WORKSPACE_DIR:-$HOME/workspace}
AGENTS_HOME=${AGENTS_HOME:-$HOME/.agents}
CLAUDE_HOME=${CLAUDE_HOME:-$HOME/.claude}
CODEX_HOME=${CODEX_HOME:-$HOME/.codex}
MANIFEST=$REPO/links.manifest
BACKUP_ROOT=${AGENT_WORKSPACE_BACKUPS:-${XDG_STATE_HOME:-$HOME/.local/state}/agent-workspace/backups}

# The plan: parallel arrays, one entry per manifest line.
# ACTIONS: ok | link | backup | wronglink | drift | skip
ACTIONS=() SOURCES=() LIVES=() SKIP_REASONS=()

die() {
  echo "link.sh: $*" >&2
  exit 2
}

# Resolve a manifest root name to its directory.
root_dir() {
  case $1 in
    workspace) echo "$WORKSPACE_DIR" ;;
    agents) echo "$AGENTS_HOME" ;;
    claude) echo "$CLAUDE_HOME" ;;
    codex) echo "$CODEX_HOME" ;;
    *) die "unknown live root '$1' in $MANIFEST" ;;
  esac
}

# Decide what must happen to one live path.
classify() {
  local source=$1 live=$2
  if [[ -L $live ]]; then
    # readlink -f so a link spelled differently but resolving to the source is fine
    if [[ $(readlink -f -- "$live") == "$(readlink -f -- "$source")" ]]; then
      echo ok
    else
      echo wronglink
    fi
  elif [[ ! -e $live ]]; then
    echo link
  elif diff -r -q -- "$live" "$source" >/dev/null 2>&1; then
    echo backup
  else
    echo drift
  fi
}

load_plan() {
  [[ -f $MANIFEST ]] || die "manifest not found: $MANIFEST"
  local source root rel only_if extra
  while read -r source root rel only_if extra; do
    [[ -z $source || $source == \#* ]] && continue
    [[ -n $root && -n $rel && -z $extra ]] || die "bad manifest line: $source"
    [[ -e $REPO/$source ]] || die "repo path missing: $REPO/$source"
    local live
    live=$(root_dir "$root")/$rel
    SOURCES+=("$REPO/$source")
    LIVES+=("$live")
    # A line is linked only where each tool it is for is installed: its own
    # root if that is a tool's (claude, codex), and the root named in its
    # optional fourth field, must already exist. The shared roots (workspace,
    # agents) are created as needed.
    local -a needed=()
    [[ $root == claude || $root == codex ]] && needed+=("$root")
    [[ -n $only_if ]] && needed+=("$only_if")
    local name dir missing=""
    for name in "${needed[@]}"; do
      dir=$(root_dir "$name") # a plain assignment, so an unknown name stops the run
      [[ -d $dir ]] || missing=$dir
    done
    if [[ -n $missing ]]; then
      ACTIONS+=(skip)
      SKIP_REASONS+=("$missing does not exist")
    else
      ACTIONS+=("$(classify "$REPO/$source" "$live")")
      SKIP_REASONS+=("")
    fi
  done <"$MANIFEST"
}

describe() {
  local i=$1
  case ${ACTIONS[i]} in
    ok) echo "ok         ${LIVES[i]}" ;;
    link) echo "link       ${LIVES[i]} -> ${SOURCES[i]}" ;;
    backup) echo "backup     ${LIVES[i]} (identical copy; moved to $BACKUP_ROOT), then link" ;;
    wronglink) echo "WRONG LINK ${LIVES[i]} -> $(readlink -- "${LIVES[i]}") (expected ${SOURCES[i]})" ;;
    drift) echo "DRIFT      ${LIVES[i]} differs from ${SOURCES[i]}" ;;
    skip) echo "skip       ${LIVES[i]} (${SKIP_REASONS[i]})" ;;
    *) die "unknown action ${ACTIONS[i]}" ;;
  esac
}

print_plan() {
  local i
  for i in "${!ACTIONS[@]}"; do describe "$i"; done
}

# Show what differs for every drifted path (stderr: it is an error report).
show_drift() {
  local i
  for i in "${!ACTIONS[@]}"; do
    if [[ ${ACTIONS[i]} == drift ]]; then
      echo "--- diff ${LIVES[i]} (live) vs ${SOURCES[i]} (repo)" >&2
      diff -ru -- "${LIVES[i]}" "${SOURCES[i]}" >&2 || true
    fi
  done
}

has_action() {
  local wanted=$1 action
  for action in "${ACTIONS[@]}"; do
    [[ $action == "$wanted" ]] && return 0
  done
  return 1
}

# True when every live path that applies here is already the right symlink.
all_ok() {
  local action
  for action in "${ACTIONS[@]}"; do
    [[ $action == ok || $action == skip ]] || return 1
  done
}

# Move a live path aside, keeping its relative name; one folder per run.
backup() {
  local live=$1 stamp=$2
  local dest=$BACKUP_ROOT/$stamp
  mkdir -p -- "$dest"
  mv -- "$live" "$dest/$(basename -- "$live")"
  echo "backed up $live -> $dest/$(basename -- "$live")"
}

apply() {
  local stamp i
  stamp=$(date -u +%Y%m%dT%H%M%SZ)
  for i in "${!ACTIONS[@]}"; do
    case ${ACTIONS[i]} in
      ok | skip) continue ;;
      backup) backup "${LIVES[i]}" "$stamp" ;;
      link) ;;
      *) die "cannot apply action ${ACTIONS[i]}" ;; # wronglink/drift never reach apply
    esac
    mkdir -p -- "$(dirname -- "${LIVES[i]}")"
    ln -s -- "${SOURCES[i]}" "${LIVES[i]}"
    echo "linked ${LIVES[i]} -> ${SOURCES[i]}"
  done
}

main() {
  local mode=apply
  case ${1:-} in
    "") ;;
    --dry-run) mode=dry-run ;;
    --check) mode=check ;;
    *) die "usage: link.sh [--dry-run | --check]" ;;
  esac
  load_plan
  print_plan

  if [[ $mode == check ]]; then
    all_ok && exit 0
    exit 1
  fi
  # Never clobber: one drifted or misdirected path means no path is touched.
  if has_action drift || has_action wronglink; then
    show_drift
    echo "link.sh: refusing to change anything; resolve the paths marked DRIFT / WRONG LINK" >&2
    exit 1
  fi
  [[ $mode == dry-run ]] || apply
}

main "$@"
