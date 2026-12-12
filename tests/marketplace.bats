#!/usr/bin/env bats
# Checks the Claude plugin files in .claude-plugin/: the plugin loads every
# skill in this repo, the names agree, and nothing in the repo stops the
# Claude apps from installing it. Reads files only.
# shellcheck disable=SC2154 # BATS_* variables are provided by bats

REPO="$BATS_TEST_DIRNAME/.."
MARKETPLACE="$REPO/.claude-plugin/marketplace.json"
PLUGIN="$REPO/.claude-plugin/plugin.json"

loaded_skills() { # skill folders the plugin loads: skills/ plus plugin.json's "skills" folders
  local dir
  for dir in skills $(jq -r '.skills[] | ltrimstr("./") | rtrimstr("/")' "$PLUGIN"); do
    (cd "$REPO" && find "$dir" -mindepth 2 -maxdepth 2 -name SKILL.md -exec dirname {} \;)
  done | sort
}

repo_skills() { # every folder in the repo that holds a SKILL.md
  (cd "$REPO" && find . -name SKILL.md -not -path './.git/*' -exec dirname {} \; | sed 's|^\./||') | sort
}

@test "the plugin loads every skill folder in the repo, and nothing else" {
  run diff <(repo_skills) <(loaded_skills)
  echo "$output"
  [ "$status" -eq 0 ]
}

@test "the marketplace, its plugin entry and plugin.json are all named agent-workspace" {
  jq -e '.name == "agent-workspace" and .plugins[0].name == "agent-workspace"' "$MARKETPLACE"
  jq -e '.name == "agent-workspace"' "$PLUGIN"
}

@test "the marketplace entry is the repo root and leaves the skill list to plugin.json" {
  jq -e '.plugins[0].source == "./" and (.plugins[0] | has("skills") | not)' "$MARKETPLACE"
}

# Anthropic's plugin docs (claude.com/docs/plugins, December 2026): a plugin
# with a top-level bin/ folder can't be installed in the Claude apps.
@test "the repo has no top-level bin folder, which the Claude apps refuse to install" {
  [ ! -e "$REPO/bin" ]
}
