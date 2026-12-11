#!/usr/bin/env bash
# The release notes the plugin ships, and the rule that reads them.
#
# - CHANGELOG.md has an entry for the plugin version that `main` ships: its
#   first version heading (`## X.Y.Z - YYYY-MM-DD`) names the version in
#   `claude/.claude-plugin/plugin.json`, and every version heading is unique.
# - `whats-new.md` next to the Claude, Cursor and Kiro skill docs is one file
#   in three byte-identical copies. Its entries are the first entries of
#   CHANGELOG.md, word for word, so its first entry is the installed version.
#   Its links are absolute, because it is read outside this repository.
# - The "What's new comes from the release notes" Rules bullet is
#   byte-identical across the five skill docs and names both sources.
#
# A version bump therefore lands with its release notes in the same pull
# request. CONTRIBUTING.md "Versioning and Releases" states the rule.

. "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
export LC_ALL=C

command -v jq >/dev/null || { echo "missing prerequisite: jq" >&2; exit 1; }
command -v git >/dev/null || { echo "missing prerequisite: git" >&2; exit 1; }

SOURCE="$REPO_ROOT/claude/.claude-plugin/plugin.json"
CHANGELOG="$REPO_ROOT/CHANGELOG.md"
CHANGELOG_URL='https://github.com/OutSystems/outsystems-mcp/blob/main/CHANGELOG.md'
HEADING='^## [0-9]+\.[0-9]+\.[0-9]+([-+][0-9A-Za-z.-]+)? - [0-9]{4}-[0-9]{2}-[0-9]{2}$'
MAX_ENTRIES=5
WHATS_NEW=(
  claude/skills/outsystems/whats-new.md
  cursor/skills/outsystems/whats-new.md
  kiro/outsystems/skills/outsystems/whats-new.md
)
DOCS=(
  SKILL.md
  claude/skills/outsystems/SKILL.md
  copilot/skill.md
  kiro/outsystems/skills/outsystems/SKILL.md
  cursor/skills/outsystems/SKILL.md
)
BULLET_LEAD="- **What's new comes from the release notes, not from memory.**"

version=$(jq -r '.version' "$SOURCE")

entry() { # file, n -> the n-th version section, heading included
  awk -v n="$2" '/^## /{i++} i==n' "$1"
}

section "CHANGELOG.md entry for the shipped version"
check_file_exists "CHANGELOG.md exists" "$CHANGELOG"
if [ -f "$CHANGELOG" ]; then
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

section "whats-new.md: the latest CHANGELOG.md entries, shipped with each plugin"
first_hash=""
for copy in "${WHATS_NEW[@]}"; do
  check_file_exists "$copy exists" "$REPO_ROOT/$copy"
  [ -f "$REPO_ROOT/$copy" ] || continue
  hash=$(git hash-object "$REPO_ROOT/$copy")
  [ -n "$first_hash" ] || first_hash=$hash
  check "$copy is byte-identical to ${WHATS_NEW[0]}" "$hash" "$first_hash"
done

NOTES="$REPO_ROOT/${WHATS_NEW[0]}"
if [ -f "$NOTES" ] && [ -f "$CHANGELOG" ]; then
  count=$(grep -cE '^## ' "$NOTES")
  check "every '## ' heading is a version heading" \
    "$(grep -E '^## ' "$NOTES" | grep -cvE "$HEADING")" "0"
  check "holds 1 to $MAX_ENTRIES entries" \
    "$([ "$count" -ge 1 ] && [ "$count" -le "$MAX_ENTRIES" ] && echo yes || echo "no: $count")" "yes"
  check "the first entry names the version in claude/.claude-plugin/plugin.json" \
    "$(grep -m1 -E '^## ' "$NOTES" | sed -E 's/^## ([^ ]+) - .*/\1/')" "$version"
  for ((i = 1; i <= count; i++)); do
    check "entry $i is entry $i of CHANGELOG.md, word for word" \
      "$(entry "$NOTES" "$i" | sed -e :a -e '/^\n*$/{$d;N;ba' -e '}')" \
      "$(entry "$CHANGELOG" "$i" | sed -e :a -e '/^\n*$/{$d;N;ba' -e '}')"
  done
  check_match "names the changelog on GitHub" "$(cat "$NOTES")" "$CHANGELOG_URL"
  check_no_match "has no relative link" "$(cat "$NOTES")" '\]\([^h)#][^)]*\)'
fi

section "the What's new Rules bullet"
first_hash=""
for doc in "${DOCS[@]}"; do
  bullet=$(grep -F -- "$BULLET_LEAD" "$REPO_ROOT/$doc")
  check "$doc carries the bullet once" "$(printf '%s\n' "$bullet" | grep -c .)" 1
  hash=$(printf '%s' "$bullet" | git hash-object --stdin)
  [ -n "$first_hash" ] || first_hash=$hash
  check "$doc: the bullet is byte-identical to ${DOCS[0]}" "$hash" "$first_hash"
done
bullet=$(grep -F -- "$BULLET_LEAD" "$REPO_ROOT/${DOCS[0]}")
check_match "the bullet names whats-new.md" "$bullet" '`whats-new\.md`'
check_match "the bullet names the changelog on GitHub" "$bullet" "$CHANGELOG_URL"

finish
