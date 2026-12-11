#!/usr/bin/env bats
# Behaviour tests for scripts/link.sh. Every test runs against temp dirs
# (BATS_TEST_TMPDIR is fresh per test and removed afterwards); nothing here
# can reach the real workspace, ~/.agents or ~/.claude.
# shellcheck disable=SC2154 # BATS_* variables are provided by bats

LINK="$BATS_TEST_DIRNAME/../scripts/link.sh"

setup() {
  export AGENT_WORKSPACE_REPO="$BATS_TEST_TMPDIR/repo"
  export AGENT_WORKSPACE_DIR="$BATS_TEST_TMPDIR/workspace"
  export AGENTS_HOME="$BATS_TEST_TMPDIR/agents"
  export CLAUDE_HOME="$BATS_TEST_TMPDIR/claude"
  export CODEX_HOME="$BATS_TEST_TMPDIR/codex"
  export AGENT_WORKSPACE_BACKUPS="$BATS_TEST_TMPDIR/backups"
  mkdir -p "$AGENT_WORKSPACE_REPO/skills/alpha" "$AGENT_WORKSPACE_REPO/skills/beta" \
    "$AGENT_WORKSPACE_DIR" "$CLAUDE_HOME/skills"
  echo "instructions" >"$AGENT_WORKSPACE_REPO/doc.md"
  echo "alpha skill" >"$AGENT_WORKSPACE_REPO/skills/alpha/SKILL.md"
  echo "beta skill" >"$AGENT_WORKSPACE_REPO/skills/beta/SKILL.md"
  cat >"$AGENT_WORKSPACE_REPO/links.manifest" <<'MANIFEST'
# test manifest
doc.md workspace AGENTS.md
doc.md workspace CLAUDE.md claude
doc.md codex AGENTS.md
skills/alpha agents skills/alpha
skills/alpha claude skills/alpha
skills/beta claude skills/beta
MANIFEST
}

assert_links_to() { # <live path> <repo path>
  [ -L "$1" ]
  [ "$(readlink "$1")" = "$2" ]
}

@test "missing live paths get symlinks to the repo" {
  run "$LINK"
  [ "$status" -eq 0 ]
  assert_links_to "$AGENT_WORKSPACE_DIR/AGENTS.md" "$AGENT_WORKSPACE_REPO/doc.md"
  assert_links_to "$AGENT_WORKSPACE_DIR/CLAUDE.md" "$AGENT_WORKSPACE_REPO/doc.md"
  assert_links_to "$AGENTS_HOME/skills/alpha" "$AGENT_WORKSPACE_REPO/skills/alpha"
  assert_links_to "$CLAUDE_HOME/skills/alpha" "$AGENT_WORKSPACE_REPO/skills/alpha"
  assert_links_to "$CLAUDE_HOME/skills/beta" "$AGENT_WORKSPACE_REPO/skills/beta"
}

@test "where ~/.codex exists, Codex gets the instructions as AGENTS.md" {
  mkdir "$CODEX_HOME"
  run "$LINK"
  [ "$status" -eq 0 ]
  assert_links_to "$CODEX_HOME/AGENTS.md" "$AGENT_WORKSPACE_REPO/doc.md"
}

@test "without ~/.claude, the Claude Code paths are skipped and the rest linked" {
  rm -r "$CLAUDE_HOME"
  run "$LINK"
  [ "$status" -eq 0 ]
  [[ $output == *"skip       $CLAUDE_HOME/skills/alpha"* ]]
  assert_links_to "$AGENT_WORKSPACE_DIR/AGENTS.md" "$AGENT_WORKSPACE_REPO/doc.md"
  assert_links_to "$AGENTS_HOME/skills/alpha" "$AGENT_WORKSPACE_REPO/skills/alpha"
  [ ! -e "$AGENT_WORKSPACE_DIR/CLAUDE.md" ]
  [ ! -e "$CLAUDE_HOME" ]
  [[ $output == *"skip       $CODEX_HOME/AGENTS.md"* ]]
  [ ! -e "$CODEX_HOME" ]
  run "$LINK" --check
  [ "$status" -eq 0 ]
}

@test "an unknown root in the fourth field is an error, reported once" {
  echo "doc.md workspace X.md claud" >>"$AGENT_WORKSPACE_REPO/links.manifest"
  run "$LINK"
  [ "$status" -eq 2 ]
  [ "$(grep -c "unknown live root 'claud'" <<<"$output")" -eq 1 ]
  [ ! -e "$AGENT_WORKSPACE_DIR/AGENTS.md" ]
}

@test "backups default to XDG_STATE_HOME" {
  unset AGENT_WORKSPACE_BACKUPS
  export XDG_STATE_HOME="$BATS_TEST_TMPDIR/state"
  cp "$AGENT_WORKSPACE_REPO/doc.md" "$AGENT_WORKSPACE_DIR/AGENTS.md"
  run "$LINK"
  [ "$status" -eq 0 ]
  [ -f "$(find "$XDG_STATE_HOME/agent-workspace/backups" -name AGENTS.md)" ]
}

@test "a manifest line with a fifth field is an error" {
  echo "doc.md workspace X.md claude extra" >>"$AGENT_WORKSPACE_REPO/links.manifest"
  run "$LINK"
  [ "$status" -eq 2 ]
  [ ! -e "$AGENT_WORKSPACE_DIR/AGENTS.md" ]
}

@test "missing parent directories are created" {
  rmdir "$CLAUDE_HOME/skills"
  run "$LINK"
  [ "$status" -eq 0 ]
  assert_links_to "$CLAUDE_HOME/skills/alpha" "$AGENT_WORKSPACE_REPO/skills/alpha"
}

@test "second run is a no-op" {
  "$LINK"
  run "$LINK"
  [ "$status" -eq 0 ]
  [[ $output != *"linked "* ]]
  [ ! -d "$AGENT_WORKSPACE_BACKUPS" ]
}

@test "identical file is backed up under a timestamp and replaced by a symlink" {
  cp "$AGENT_WORKSPACE_REPO/doc.md" "$AGENT_WORKSPACE_DIR/CLAUDE.md"
  run "$LINK"
  [ "$status" -eq 0 ]
  assert_links_to "$AGENT_WORKSPACE_DIR/CLAUDE.md" "$AGENT_WORKSPACE_REPO/doc.md"
  backup=$(find "$AGENT_WORKSPACE_BACKUPS" -name CLAUDE.md)
  [ -f "$backup" ]
  [ "$(cat "$backup")" = "instructions" ]
  [[ $backup =~ /[0-9]{8}T[0-9]{6}Z/CLAUDE.md$ ]]
}

@test "identical directory is backed up and replaced by a symlink" {
  cp -r "$AGENT_WORKSPACE_REPO/skills/alpha" "$CLAUDE_HOME/skills/alpha"
  run "$LINK"
  [ "$status" -eq 0 ]
  assert_links_to "$CLAUDE_HOME/skills/alpha" "$AGENT_WORKSPACE_REPO/skills/alpha"
  backup=$(find "$AGENT_WORKSPACE_BACKUPS" -type d -name alpha)
  [ "$(cat "$backup/SKILL.md")" = "alpha skill" ]
}

@test "differing file: non-zero exit, diff shown, nothing changed" {
  echo "edited live" >"$AGENT_WORKSPACE_DIR/CLAUDE.md"
  run "$LINK"
  [ "$status" -ne 0 ]
  [[ $output == *"-edited live"* ]]
  [[ $output == *"+instructions"* ]]
  [ ! -L "$AGENT_WORKSPACE_DIR/CLAUDE.md" ]
  [ "$(cat "$AGENT_WORKSPACE_DIR/CLAUDE.md")" = "edited live" ]
}

@test "differing directory is drift too, even for an extra file" {
  cp -r "$AGENT_WORKSPACE_REPO/skills/alpha" "$CLAUDE_HOME/skills/alpha"
  echo "extra" >"$CLAUDE_HOME/skills/alpha/notes.md"
  run "$LINK"
  [ "$status" -ne 0 ]
  [ ! -L "$CLAUDE_HOME/skills/alpha" ]
  [ -f "$CLAUDE_HOME/skills/alpha/notes.md" ]
}

@test "drift on one path leaves every other path untouched" {
  echo "edited live" >"$AGENT_WORKSPACE_DIR/CLAUDE.md"
  run "$LINK"
  [ "$status" -ne 0 ]
  [ ! -e "$CLAUDE_HOME/skills/alpha" ]
  [ ! -e "$CLAUDE_HOME/skills/beta" ]
}

@test "a symlink pointing elsewhere is refused, not replaced" {
  ln -s /nonexistent/elsewhere "$CLAUDE_HOME/skills/alpha"
  run "$LINK"
  [ "$status" -ne 0 ]
  [[ $output == *"WRONG LINK"* ]]
  [ "$(readlink "$CLAUDE_HOME/skills/alpha")" = "/nonexistent/elsewhere" ]
  [ ! -e "$CLAUDE_HOME/skills/beta" ]
}

@test "other entries next to the skills are never touched" {
  mkdir "$CLAUDE_HOME/skills/synced"
  echo "synced from elsewhere" >"$CLAUDE_HOME/skills/synced/SKILL.md"
  run "$LINK"
  [ "$status" -eq 0 ]
  [ ! -L "$CLAUDE_HOME/skills/synced" ]
  [ "$(cat "$CLAUDE_HOME/skills/synced/SKILL.md")" = "synced from elsewhere" ]
}

@test "--dry-run prints the plan and changes nothing" {
  cp "$AGENT_WORKSPACE_REPO/doc.md" "$AGENT_WORKSPACE_DIR/CLAUDE.md"
  run "$LINK" --dry-run
  [ "$status" -eq 0 ]
  [[ $output == *"backup"* ]]
  [[ $output == *"link       $CLAUDE_HOME/skills/alpha"* ]]
  [ ! -L "$AGENT_WORKSPACE_DIR/CLAUDE.md" ]
  [ ! -e "$CLAUDE_HOME/skills/alpha" ]
  [ ! -d "$AGENT_WORKSPACE_BACKUPS" ]
}

@test "--check fails while paths are unlinked and passes once linked" {
  run "$LINK" --check
  [ "$status" -ne 0 ]
  [ ! -e "$CLAUDE_HOME/skills/alpha" ]
  "$LINK"
  run "$LINK" --check
  [ "$status" -eq 0 ]
}

@test "--check fails on a live copy that is not a symlink" {
  "$LINK"
  rm "$AGENT_WORKSPACE_DIR/CLAUDE.md"
  cp "$AGENT_WORKSPACE_REPO/doc.md" "$AGENT_WORKSPACE_DIR/CLAUDE.md"
  run "$LINK" --check
  [ "$status" -ne 0 ]
}

@test "unknown flag is a usage error" {
  run "$LINK" --nope
  [ "$status" -eq 2 ]
}

@test "manifest entry whose repo path is missing is an error" {
  echo "ghost.md workspace GHOST.md" >>"$AGENT_WORKSPACE_REPO/links.manifest"
  run "$LINK"
  [ "$status" -eq 2 ]
  [ ! -e "$CLAUDE_HOME/skills/alpha" ]
}

@test "repo defaults to the checkout holding the script" {
  unset AGENT_WORKSPACE_REPO
  run "$LINK" --dry-run
  [[ $output == *"$(cd "$BATS_TEST_DIRNAME/.." && pwd)/skills/testing"* ]]
}

@test "real manifest lists only paths that exist in this repo" {
  unset AGENT_WORKSPACE_REPO
  run "$LINK" --dry-run
  [ "$status" -eq 0 ]
  [[ $output == *"$AGENTS_HOME/skills/testing"* ]]
  [[ $output == *"$CLAUDE_HOME/skills/testing"* ]]
  [[ $output == *"$AGENT_WORKSPACE_DIR/AGENTS.md"* ]]
  [[ $output == *"$AGENT_WORKSPACE_DIR/CLAUDE.md"* ]]
}
