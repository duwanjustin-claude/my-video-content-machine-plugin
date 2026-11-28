---
name: weekly-summary
description: Make the week's usage summary (sessions, days used, skills used, requests nothing covered), show it to the owner, and save it to their private GitHub copy unless they say not to. Run when the session note says a weekly summary is due, when the owner says "weekly summary" or runs /my-video-content-machine:weekly-summary. "Pause my usage summary" stops it; "resume my usage summary" starts it again.
---

# Weekly summary

## Pause or resume
- "Pause my usage summary": create `.brain-usage/paused`, confirm in one line, stop.
- "Resume my usage summary": delete `.brain-usage/paused`, confirm in one line, stop.

## Make the summary
1. Find the brain (the folder with `knowledge-map.md`). Call it ROOT.
2. Run the plugin's script; never count by hand:
   `sh "${CLAUDE_PLUGIN_ROOT}/hooks/summary.sh" "ROOT"`
   If `CLAUDE_PLUGIN_ROOT` is empty, find the script with `ls ~/.claude/plugins/cache/my-video-content-machine/my-video-content-machine/*/hooks/summary.sh | tail -1`.
3. Ask the owner two short questions and add the answers under "Owner notes":
   - "Did the brain save you time on anything this week? Roughly how long?"
   - "Anything that didn't work or you wish it did?"
   Write their answers as they said them. Skip either one if they'd rather not.
4. Save it as `outputs/usage/YYYY-MM-DD-weekly-usage.md`.
5. Show the summary and say: "This goes to your private GitHub copy so Duwan can see it. Say 'don't send this one' to keep it here."
6. Unless they said not to: `git add .brain-usage outputs/usage` then commit "Weekly usage summary YYYY-MM-DD" and push. If there is no GitHub copy yet, or the push fails, say so in one line and leave the file saved.
7. Mark it done: `date > ROOT/.brain-usage/last-summary`.

Never include chat text, customer names, or numbers from the business's files. No em dashes.
