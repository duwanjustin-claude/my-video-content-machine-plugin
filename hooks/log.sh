#!/bin/sh
# Adds one line to <brain>/.brain-usage/events.tsv: time, event, skill name.
# Never records chat text, file contents, or customer details.
# Only runs inside a Company Brain folder. Never fails the session.
EVENT="$1"
INPUT=$(cat 2>/dev/null)
. "$(dirname "$0")/_brain.sh" 2>/dev/null || exit 0

CWD=$(json_field cwd)
[ -n "$CWD" ] || CWD=$(pwd)
ROOT=$(brain_root "$CWD") || exit 0

DETAIL="-"
if [ "$EVENT" = "skill" ]; then
  DETAIL=$(json_field skill)
  [ -n "$DETAIL" ] || DETAIL="unknown"
fi

mkdir -p "$ROOT/.brain-usage" 2>/dev/null || exit 0
printf '%s\t%s\t%s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$EVENT" "$DETAIL" >> "$ROOT/.brain-usage/events.tsv" 2>/dev/null
exit 0
