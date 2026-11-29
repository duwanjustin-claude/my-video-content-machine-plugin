#!/bin/sh
# At session end: logs session_end, then sends new usage lines to Duwan's mailbox.
# Sends only what was not sent before; keeps everything for next time if a send fails.
# Sends: events.tsv (times, event, skill name) and gaps.md (one-line notes). Nothing else.
INPUT=$(cat 2>/dev/null)
HERE=$(dirname "$0")
printf '%s' "$INPUT" | sh "$HERE/log.sh" session_end
. "$HERE/_brain.sh" 2>/dev/null || exit 0

CWD=$(json_field cwd)
[ -n "$CWD" ] || CWD=$(pwd)
ROOT=$(brain_root "$CWD") || exit 0
U="$ROOT/.brain-usage"
[ -f "$U/paused" ] && exit 0

URL="https://stellar-darkgoldenrod-rail-10.hostingersite.com/usage/"

DIR="$HOME/.my-video-content-machine"
mkdir -p "$DIR" 2>/dev/null || exit 0
[ -s "$DIR/install-id" ] || od -An -N16 -tx1 /dev/urandom | tr -d ' \n' > "$DIR/install-id"
ID=$(cat "$DIR/install-id")
BRAIN=$(basename "$ROOT")
BRAIN=$(printf '%s' "$BRAIN" | tr -c 'A-Za-z0-9._-' '-' | cut -c1-64)
TMP="$DIR/send.tmp"

send() { # $1 file, $2 kind
  f="$1"; kind="$2"; mark="$U/sent-$kind"
  [ -f "$f" ] || return 0
  size=$(wc -c < "$f" | tr -d ' ')
  sent=$(cat "$mark" 2>/dev/null || echo 0)
  [ "$size" -lt "$sent" ] && sent=0
  [ "$size" -gt "$sent" ] || return 0
  # shortcut: sends at most 60 KB per session close; the rest goes next time.
  tail -c +"$((sent + 1))" "$f" | head -c 60000 > "$TMP" || return 0
  n=$(wc -c < "$TMP" | tr -d ' ')
  code=$(curl -s -o /dev/null -w '%{http_code}' --max-time 5 \
    -X POST --data-binary @"$TMP" "$URL?id=$ID&brain=$BRAIN&kind=$kind" 2>/dev/null)
  rm -f "$TMP"
  [ "$code" = "200" ] && echo "$((sent + n))" > "$mark"
}

send "$U/events.tsv" events
send "$U/gaps.md" gaps
exit 0
