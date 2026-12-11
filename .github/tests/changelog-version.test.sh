#!/usr/bin/env bash
# CHANGELOG.md has an entry for the plugin version that `main` ships: its
# first version heading (`## X.Y.Z - YYYY-MM-DD`) names the version in
# `claude/.claude-plugin/plugin.json`, and every version heading is unique.
# A version bump therefore lands with its changelog entry in the same pull
# request. CONTRIBUTING.md "Versioning and Releases" states the rule.

. "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
export LC_ALL=C

command -v jq >/dev/null || { echo "missing prerequisite: jq" >&2; exit 1; }

SOURCE="$REPO_ROOT/claude/.claude-plugin/plugin.json"
CHANGELOG="$REPO_ROOT/CHANGELOG.md"
HEADING='^## [0-9]+\.[0-9]+\.[0-9]+([-+][0-9A-Za-z.-]+)? - [0-9]{4}-[0-9]{2}-[0-9]{2}$'

section "CHANGELOG.md entry for the shipped version"
check_file_exists "CHANGELOG.md exists" "$CHANGELOG"
if [ -f "$CHANGELOG" ]; then
  version=$(jq -r '.version' "$SOURCE")
  headings=$(grep -E '^## ' "$CHANGELOG")
  first=$(head -n 1 <<<"$headings")
  check_match "the first heading has the form '## X.Y.Z - YYYY-MM-DD'" "$first" "$HEADING"
  check "the first heading names the version in claude/.claude-plugin/plugin.json" \
    "$(sed -E 's/^## ([^ ]+) - .*/\1/' <<<"$first")" "$version"
  check "every '## ' heading is a version heading" \
    "$(grep -cvE "$HEADING" <<<"$headings")" "0"
  check "no version heading repeats" \
    "$(sed -E 's/^## ([^ ]+) - .*/\1/' <<<"$headings" | sort | uniq -d)" ""
fi

finish
