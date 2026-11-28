---
name: ask-the-brain
description: Answer a question about the business using only the Company Brain, with the page after each fact, and say plainly when the brain does not cover it. Run when the owner asks about their own business ("what's our...", "who are our...", "what did we decide about...", "what does my brain say"), or runs /my-video-content-machine:ask-the-brain. Also runs on "check that": re-checks the last answer fact by fact.
---

# Ask the brain

1. Find the brain (the folder with `knowledge-map.md`). Read `wiki/index.md`, then open the pages that match.
2. Answer first, in plain words, short. After each fact, name the page in brackets, like `[wiki/offer.md]`.
3. Anything the pages do not say: write "not in the brain yet" and offer to file it with `file-this`. Then add one line to `.brain-usage/gaps.md`: today's date and the kind of question, in under 12 words, with no customer names.
4. `CONFIRM_WITH_OWNER` means not known yet. Say so; never treat it as fact.
5. General knowledge only after saying the brain does not cover it, and labeled as general.

## "Check that"

Re-read the pages behind the last answer. For each fact, say: backed (page), contradicted (page and what it says), or not on file. Offer one fix. Change nothing until the owner says yes.

No em dashes. Never make up a fact, number, price, phone number, address or name.
