#!/usr/bin/env bats
# Checks that the Claude plugin marketplace (.claude-plugin/marketplace.json)
# lists exactly the skills in this repo, so a new or removed skill can't be
# forgotten there. Reads files only.
# shellcheck disable=SC2154 # BATS_* variables are provided by bats

REPO="$BATS_TEST_DIRNAME/.."
MARKETPLACE="$REPO/.claude-plugin/marketplace.json"

listed_skills() { # the "./…" skill paths in the marketplace, without "./"
  grep -o '"\./[^"]*skills/[^"]*"' "$MARKETPLACE" | tr -d '"' | sed 's|^\./||' | sort
}

repo_skills() { # every folder in the repo that holds a SKILL.md
  (cd "$REPO" && find skills starter-kit/skills -name SKILL.md -exec dirname {} \;) | sort
}

@test "the marketplace lists every skill folder in the repo, and nothing else" {
  run diff <(repo_skills) <(listed_skills)
  echo "$output"
  [ "$status" -eq 0 ]
}

@test "the marketplace and its plugin are named agent-workspace" {
  [ "$(grep -c '"name": "agent-workspace"' "$MARKETPLACE")" -eq 2 ]
}
