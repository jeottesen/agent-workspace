#!/usr/bin/env bats
# Checks every SKILL.md's front matter against the Agent Skills rules, and
# against the YAML slips that make strict parsers (the Claude apps among
# them) reject a skill. This is a pattern check, not a YAML parser, so it
# asks for a simple form: each key once, on one "key: value" line (nested
# keys such as metadata aren't supported). A value that holds ": " or " #",
# ends in ":" or starts with a YAML symbol must be quoted, with no quote
# or backslash inside the quotes. Reads files only.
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

value_of() { # value_of FILE KEY: the key's value, without surrounding quotes
  front_matter "$1" | sed -n "s/^$2: //p" | sed -E "s/^\"(.*)\"$/\\1/; s/^'(.*)'$/\\1/"
}

check_skill() { # prints one line per problem in one SKILL.md
  local file="$1" dir name desc line key value inner seen=" "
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
    case "$seen" in
      *" $key "*) echo "$file: $key appears twice" ;;
      *) seen+="$key " ;;
    esac
    case "$key" in
      name | description | license | allowed-tools | compatibility) ;;
      *) echo "$file: key not supported here: $key" ;;
    esac
    inner=${value#?}
    inner=${inner%?}
    case "$value" in
      \"?*\") case "$inner" in *[\"\\]*) echo "$file: $key has a quote or backslash inside its quotes" ;; *) ;; esac ;;
      \'?*\') case "$inner" in *\'*) echo "$file: $key has a quote inside its quotes" ;; *) ;; esac ;;
      \"* | \'*) echo "$file: $key opens a quote it doesn't close" ;;
      *": "* | *" #"* | *: | [\[\]\{\}\>\|\*\&\!%\@\`\#,?:-]*)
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
