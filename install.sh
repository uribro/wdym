#!/usr/bin/env bash
# wdym installer for any coding agent that reads an instructions file.
# Adds the wdym rules to AGENTS.md in the current folder, or to the file you name.
#
#   install.sh                 add the rules to ./AGENTS.md
#   install.sh --file PATH     add them to another instructions file
#   install.sh --remove        take them out again (with --file for another file)
set -euo pipefail

FILE="AGENTS.md"
REMOVE=0
while [ $# -gt 0 ]; do
  case "$1" in
    --file) FILE="${2:?--file needs a path}"; shift 2 ;;
    --remove) REMOVE=1; shift ;;
    -h|--help) sed -n '2,8p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "wdym: unknown option $1" >&2; exit 1 ;;
  esac
done

START="<!-- wdym:start -->"
END="<!-- wdym:end -->"
RAW="https://raw.githubusercontent.com/uribro/wdym/main/RULES.md"

strip() {
  # Print the file without an existing wdym block.
  awk -v s="$START" -v e="$END" '$0==s{skip=1} !skip{print} $0==e{skip=0}' "$1"
}

if [ "$REMOVE" -eq 1 ]; then
  if [ -f "$FILE" ] && grep -qF "$START" "$FILE"; then
    tmp="$(mktemp)"; strip "$FILE" > "$tmp"; cat "$tmp" > "$FILE"; rm -f "$tmp"
    echo "wdym: removed from $FILE"
  else
    echo "wdym: nothing to remove in $FILE"
  fi
  exit 0
fi

# Use the rules next to this script when run from a clone; otherwise download them.
HERE="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || true)"
if [ -n "$HERE" ] && [ -f "$HERE/RULES.md" ]; then
  RULES="$(cat "$HERE/RULES.md")"
else
  RULES="$(curl -fsSL "$RAW")"
fi
[ -n "$RULES" ] || { echo "wdym: could not read the rules" >&2; exit 1; }

tmp="$(mktemp)"
if [ -f "$FILE" ]; then strip "$FILE" > "$tmp"; fi
# One blank line before the block when the file already has content.
if [ -s "$tmp" ] && [ -n "$(tail -n 1 "$tmp")" ]; then echo >> "$tmp"; fi
{ echo "$START"; echo "$RULES"; echo "$END"; } >> "$tmp"
mkdir -p "$(dirname "$FILE")"
cat "$tmp" > "$FILE"; rm -f "$tmp"
echo "wdym: rules added to $FILE"
