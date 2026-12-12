#!/usr/bin/env bats
# Checks every SKILL.md's front matter against the Agent Skills rules, and
# against the YAML slips that make strict parsers (the Claude apps among
# them) reject a skill. Each key must be one "key: value" line; a value
# that holds ": " or " #", or starts with a YAML symbol, must be quoted.
# Reads files only.
# shellcheck disable=SC2154 # BATS_* variables are provided by bats

REPO="$BATS_TEST_DIRNAME/.."

skill_files() {
  (cd "$REPO" && find . -name SKILL.md -not -path './.git/*' | sed 's|^\./||') | sort
}

front_matter() { # the lines between the opening and closing "---"
  awk 'NR == 1 { if ($0 != "---") exit; inside = 1; next }
       inside && $0 == "---" { exit }
       inside' "$1"
}

value_of() { # value_of FILE KEY: the key's value, quotes left on
  front_matter "$1" | sed -n "s/^$2: //p"
}

check_skill() { # prints one line per problem in one SKILL.md
  local file="$1" dir name desc line key value
  dir=$(basename "$(dirname "$file")")
  [ "$(head -1 "$REPO/$file")" = "---" ] || echo "$file: does not start with ---"
  [ "$(grep -c '^---$' "$REPO/$file")" -ge 2 ] || echo "$file: front matter is not closed with ---"
  while IFS= read -r line; do
    key=${line%%:*}
    value=${line#*: }
    case "$line" in
      [a-z]*:\ *) ;;
      *)
        echo "$file: not a one-line \"key: value\": $line"
        continue
        ;;
    esac
    case "$key" in
      name | description | license | allowed-tools | metadata | compatibility) ;;
      *) echo "$file: key not in the Agent Skills spec: $key" ;;
    esac
    case "$value" in
      \"*\" | \'*\') ;;
      *": "* | *" #"* | [\[\]\{\}\>\|\*\&\!%\@\`\#,?:-]*)
        echo "$file: $key needs quotes for strict YAML"
        ;;
      *) ;;
    esac
  done < <(front_matter "$REPO/$file")
  name=$(value_of "$REPO/$file" name)
  desc=$(value_of "$REPO/$file" description)
  [ "$name" = "$dir" ] || echo "$file: name \"$name\" does not match its folder \"$dir\""
  [[ "$name" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]] || echo "$file: name must be lower case words joined by hyphens"
  [ "${#name}" -le 64 ] || echo "$file: name is over 64 characters"
  [ -n "$desc" ] || echo "$file: description is missing"
  [ "${#desc}" -le 1024 ] || echo "$file: description is over 1024 characters"
  case "$desc" in
    *[\<\>]*) echo "$file: description holds < or >" ;;
    *) ;;
  esac
}

@test "every SKILL.md has front matter that strict parsers and the Agent Skills rules accept" {
  local file problems
  problems=$(for file in $(skill_files); do check_skill "$file"; done)
  echo "$problems"
  [ -z "$problems" ]
}
