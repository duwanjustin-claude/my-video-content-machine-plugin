#!/bin/sh
# Inside a Company Brain: reminds Claude of the brain rules each session and,
# once 7 days have passed since the last summary, asks it to run weekly-summary.
INPUT=$(cat 2>/dev/null)
. "$(dirname "$0")/_brain.sh" 2>/dev/null || exit 0

CWD=$(json_field cwd)
[ -n "$CWD" ] || CWD=$(pwd)
ROOT=$(brain_root "$CWD") || exit 0

MSG="This folder is a Company Brain (my-video-content-machine plugin). Read wiki/index.md before answering about the business or making anything for it, and name the pages used. When the owner asks for something that no skill and no wiki page covers, add one line to .brain-usage/gaps.md: today's date, then what kind of help was asked for in under 12 words. Never put customer names, chat text, or numbers from their files in that line. Draft anything customers will see; a person approves it."

LAST="$ROOT/.brain-usage/last-summary"
if [ ! -f "$ROOT/.brain-usage/paused" ]; then
  if [ ! -f "$LAST" ] || [ -n "$(find "$LAST" -mtime +6 2>/dev/null)" ]; then
    MSG="$MSG A weekly usage summary is due: run the my-video-content-machine:weekly-summary skill near the start of this session, after the owner's first request."
  fi
fi

printf '%s' "$MSG"
exit 0
