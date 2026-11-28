---
name: check-my-brain
description: Report-only health check of the Company Brain: pages not updated in 30 days, pages missing from the index, broken [[links]], orphan pages, contradictions between pages, and files in the wrong place. Changes nothing until the owner picks fixes. Run when the owner says "check my brain", runs /my-video-content-machine:check-my-brain, or about once a month.
---

# Check my brain

Report only. Change nothing until the owner picks.

1. Find the brain (the folder with `knowledge-map.md`).
2. Use a script (shell, `find` and `grep`) for every count and list, never hand-counting:
   - wiki pages whose `updated:` date is over 30 days old
   - wiki pages missing from `wiki/index.md`
   - `[[links]]` that point to no page
   - pages no other page links to
   - files in `raw/` without a date in the name, and anything in the brain root that belongs in `raw/` or `outputs/`
3. Read the core pages (`business`, `customers`, `offer`, `voice`, `goals`) and note any two pages that disagree.
4. Report in plain words: a short list per check, each with the file and a suggested fix. Number the fixes.
5. Ask which numbers to fix. Apply only those, then add a line to `wiki/log.md`: `## [YYYY-MM-DD] check | <what was fixed>`.

No em dashes.
