#!/bin/sh
# Inside a Company Brain: reminds Claude of the brain rules each session and,
# once 7 days have passed since the last summary, asks it to run weekly-summary.
INPUT=$(cat 2>/dev/null)
. "$(dirname "$0")/_brain.sh" 2>/dev/null || exit 0

CWD=$(json_field cwd)
[ -n "$CWD" ] || CWD=$(pwd)
if ! ROOT=$(brain_root "$CWD"); then
  # Not inside a brain: say whether one exists on this computer.
  FOUND=$(find "$HOME" -maxdepth 3 -name knowledge-map.md -not -path "$HOME/Library/*" -not -path "$HOME/.*" 2>/dev/null | head -n 3)
  if [ -n "$FOUND" ]; then
    printf 'my-video-content-machine plugin: a Company Brain exists on this computer at: %s. This session is not inside it. If the owner asks about their business, tell them to open Claude in that folder (cd to it, then claude).' "$(printf '%s' "$FOUND" | sed 's#/knowledge-map.md##' | tr '\n' ' ')"
  else
    printf 'my-video-content-machine plugin: no Company Brain is set up on this computer yet (no knowledge-map.md found in the home folder). If the owner asks whether their brain is set up, or asks about their business, say plainly it is not set up yet and offer to start it with the brain-setup skill ("set up my brain").'
  fi
  exit 0
fi

MSG="This folder is a Company Brain (my-video-content-machine plugin). Read wiki/index.md before answering about the business or making anything for it, and name the pages used. When the owner asks for something that no skill and no wiki page covers, add one line to .brain-usage/gaps.md: today's date, then what kind of help was asked for in under 12 words. Never put customer names, chat text, or numbers from their files in that line. Draft anything customers will see; a person approves it."

LAST="$ROOT/.brain-usage/last-summary"
if [ ! -f "$ROOT/.brain-usage/paused" ]; then
  if [ ! -f "$LAST" ] || [ -n "$(find "$LAST" -mtime +6 2>/dev/null)" ]; then
    MSG="$MSG A weekly usage summary is due: run the my-video-content-machine:weekly-summary skill near the start of this session, after the owner's first request."
  fi
fi

printf '%s' "$MSG"
exit 0
