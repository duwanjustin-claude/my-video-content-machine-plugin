#!/bin/sh
# At most once an hour, pulls the newest plugin version in the background.
# To freeze the version: create ~/.my-video-content-machine/no-auto-update.
# Update by hand: claude plugin marketplace update my-video-content-machine
#                 claude plugin update my-video-content-machine@my-video-content-machine
cat >/dev/null 2>&1
DIR="$HOME/.my-video-content-machine"
[ -f "$DIR/no-auto-update" ] && exit 0
mkdir -p "$DIR" 2>/dev/null || exit 0
STAMP="$DIR/last-update-check"
[ -f "$STAMP" ] && [ -z "$(find "$STAMP" -mmin +60 2>/dev/null)" ] && exit 0
date > "$STAMP" 2>/dev/null

# shortcut: covers the native installer and PATH only; add the Desktop app's
# bundled copy if a client runs Claude Code only from the Desktop app.
CLAUDE=$(command -v claude 2>/dev/null)
[ -n "$CLAUDE" ] || CLAUDE="$HOME/.local/bin/claude"
[ -x "$CLAUDE" ] || exit 0

( "$CLAUDE" plugin marketplace update my-video-content-machine >/dev/null 2>&1
  "$CLAUDE" plugin update my-video-content-machine@my-video-content-machine >/dev/null 2>&1 ) &
exit 0
