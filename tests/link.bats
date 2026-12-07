#!/usr/bin/env bats
# Behaviour tests for scripts/link.sh. Every test runs against temp dirs
# (BATS_TEST_TMPDIR is fresh per test and removed afterwards); nothing here
# can reach the real workspace or ~/.claude.
# shellcheck disable=SC2154 # BATS_* variables are provided by bats

LINK="$BATS_TEST_DIRNAME/../scripts/link.sh"

setup() {
  export CLAUDE_WORKSPACE_REPO="$BATS_TEST_TMPDIR/repo"
  export CLAUDE_WORKSPACE_DIR="$BATS_TEST_TMPDIR/workspace"
  export CLAUDE_HOME="$BATS_TEST_TMPDIR/claude"
  mkdir -p "$CLAUDE_WORKSPACE_REPO/skills/alpha" "$CLAUDE_WORKSPACE_REPO/skills/beta" \
    "$CLAUDE_WORKSPACE_DIR" "$CLAUDE_HOME/skills"
  echo "instructions" >"$CLAUDE_WORKSPACE_REPO/doc.md"
  echo "alpha skill" >"$CLAUDE_WORKSPACE_REPO/skills/alpha/SKILL.md"
  echo "beta skill" >"$CLAUDE_WORKSPACE_REPO/skills/beta/SKILL.md"
  cat >"$CLAUDE_WORKSPACE_REPO/links.manifest" <<'MANIFEST'
# test manifest
doc.md workspace CLAUDE.md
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
  assert_links_to "$CLAUDE_WORKSPACE_DIR/CLAUDE.md" "$CLAUDE_WORKSPACE_REPO/doc.md"
  assert_links_to "$CLAUDE_HOME/skills/alpha" "$CLAUDE_WORKSPACE_REPO/skills/alpha"
  assert_links_to "$CLAUDE_HOME/skills/beta" "$CLAUDE_WORKSPACE_REPO/skills/beta"
}

@test "missing parent directories are created" {
  rmdir "$CLAUDE_HOME/skills"
  run "$LINK"
  [ "$status" -eq 0 ]
  assert_links_to "$CLAUDE_HOME/skills/alpha" "$CLAUDE_WORKSPACE_REPO/skills/alpha"
}

@test "second run is a no-op" {
  "$LINK"
  run "$LINK"
  [ "$status" -eq 0 ]
  [[ $output != *"linked "* ]]
  [ ! -d "$CLAUDE_HOME/backups" ]
}

@test "identical file is backed up under a timestamp and replaced by a symlink" {
  cp "$CLAUDE_WORKSPACE_REPO/doc.md" "$CLAUDE_WORKSPACE_DIR/CLAUDE.md"
  run "$LINK"
  [ "$status" -eq 0 ]
  assert_links_to "$CLAUDE_WORKSPACE_DIR/CLAUDE.md" "$CLAUDE_WORKSPACE_REPO/doc.md"
  backup=$(find "$CLAUDE_HOME/backups/claude-workspace" -name CLAUDE.md)
  [ -f "$backup" ]
  [ "$(cat "$backup")" = "instructions" ]
  [[ $backup =~ /[0-9]{8}T[0-9]{6}Z/CLAUDE.md$ ]]
}

@test "identical directory is backed up and replaced by a symlink" {
  cp -r "$CLAUDE_WORKSPACE_REPO/skills/alpha" "$CLAUDE_HOME/skills/alpha"
  run "$LINK"
  [ "$status" -eq 0 ]
  assert_links_to "$CLAUDE_HOME/skills/alpha" "$CLAUDE_WORKSPACE_REPO/skills/alpha"
  backup=$(find "$CLAUDE_HOME/backups/claude-workspace" -type d -name alpha)
  [ "$(cat "$backup/SKILL.md")" = "alpha skill" ]
}

@test "differing file: non-zero exit, diff shown, nothing changed" {
  echo "edited live" >"$CLAUDE_WORKSPACE_DIR/CLAUDE.md"
  run "$LINK"
  [ "$status" -ne 0 ]
  [[ $output == *"-edited live"* ]]
  [[ $output == *"+instructions"* ]]
  [ ! -L "$CLAUDE_WORKSPACE_DIR/CLAUDE.md" ]
  [ "$(cat "$CLAUDE_WORKSPACE_DIR/CLAUDE.md")" = "edited live" ]
}

@test "differing directory is drift too, even for an extra file" {
  cp -r "$CLAUDE_WORKSPACE_REPO/skills/alpha" "$CLAUDE_HOME/skills/alpha"
  echo "extra" >"$CLAUDE_HOME/skills/alpha/notes.md"
  run "$LINK"
  [ "$status" -ne 0 ]
  [ ! -L "$CLAUDE_HOME/skills/alpha" ]
  [ -f "$CLAUDE_HOME/skills/alpha/notes.md" ]
}

@test "drift on one path leaves every other path untouched" {
  echo "edited live" >"$CLAUDE_WORKSPACE_DIR/CLAUDE.md"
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
  echo "from claude.ai" >"$CLAUDE_HOME/skills/synced/SKILL.md"
  run "$LINK"
  [ "$status" -eq 0 ]
  [ ! -L "$CLAUDE_HOME/skills/synced" ]
  [ "$(cat "$CLAUDE_HOME/skills/synced/SKILL.md")" = "from claude.ai" ]
}

@test "--dry-run prints the plan and changes nothing" {
  cp "$CLAUDE_WORKSPACE_REPO/doc.md" "$CLAUDE_WORKSPACE_DIR/CLAUDE.md"
  run "$LINK" --dry-run
  [ "$status" -eq 0 ]
  [[ $output == *"backup"* ]]
  [[ $output == *"link       $CLAUDE_HOME/skills/alpha"* ]]
  [ ! -L "$CLAUDE_WORKSPACE_DIR/CLAUDE.md" ]
  [ ! -e "$CLAUDE_HOME/skills/alpha" ]
  [ ! -d "$CLAUDE_HOME/backups" ]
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
  rm "$CLAUDE_WORKSPACE_DIR/CLAUDE.md"
  cp "$CLAUDE_WORKSPACE_REPO/doc.md" "$CLAUDE_WORKSPACE_DIR/CLAUDE.md"
  run "$LINK" --check
  [ "$status" -ne 0 ]
}

@test "unknown flag is a usage error" {
  run "$LINK" --nope
  [ "$status" -eq 2 ]
}

@test "manifest entry whose repo path is missing is an error" {
  echo "ghost.md workspace GHOST.md" >>"$CLAUDE_WORKSPACE_REPO/links.manifest"
  run "$LINK"
  [ "$status" -eq 2 ]
  [ ! -e "$CLAUDE_HOME/skills/alpha" ]
}

@test "repo defaults to the checkout holding the script" {
  unset CLAUDE_WORKSPACE_REPO
  run "$LINK" --dry-run
  [[ $output == *"$(cd "$BATS_TEST_DIRNAME/.." && pwd)/skills/testing"* ]]
}

@test "real manifest lists only paths that exist in this repo" {
  unset CLAUDE_WORKSPACE_REPO
  run "$LINK" --dry-run
  [ "$status" -eq 0 ]
  [[ $output == *"$CLAUDE_HOME/skills/testing"* ]]
  [[ $output == *"$CLAUDE_WORKSPACE_DIR/CLAUDE.md"* ]]
}
