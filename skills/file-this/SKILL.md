---
name: file-this
description: Add a new source to the Company Brain: save the original in raw/, write a summary page, update the wiki pages it touches, the index and the log. Run when the owner gives a file, link, photo, transcript or notes and says "file this", "add this to my brain", "save this", or runs /my-video-content-machine:file-this. Needs knowledge-map.md in this folder; without one, suggest brain-setup.
---

# File this

1. Find the brain: the folder with `knowledge-map.md` (this folder or a parent). None: stop, write nothing, and offer `brain-setup`.
2. Read `knowledge-map.md` for where each kind of file goes and what the brain refuses.
3. Refused items (passwords, card numbers, keys, customer personal details): write nothing, say why in one line, stop.
4. Save the original under the right `raw/` folder as `YYYY-MM-DD-<short-name>.<ext>`. Never edit, rename or move it after that. Add frontmatter to text files: source, title, author, date, how it was fetched.
5. Write `wiki/sources/<same-name>.md`: the key points, what is new, and anything that contradicts an existing page.
6. Update the pages it touches (`business.md`, `customers.md`, `offer.md`, `voice.md`, `goals.md`, departments, people, decisions). Set `updated:` to today on each. Newest source wins a conflict; write the older version and both dates in `wiki/decisions.md`.
7. Add any new page to `wiki/index.md`, and add a line to `wiki/log.md`: `## [YYYY-MM-DD] file | <title>`.
8. Tell the owner in plain words: where the original went, which pages are new or changed, and anything marked `CONFIRM_WITH_OWNER`. Any count you report comes from a script.

Rules: never make up a fact, number, price, phone number, address or name. No em dashes.
