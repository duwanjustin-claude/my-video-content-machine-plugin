---
name: brain-setup
description: Build a new Company Brain for a business on this computer, from an interview and any past work (a Claude chat export, existing folders), in the Karpathy LLM Wiki pattern. Run when the owner says "set up my brain", "start my company brain", runs /my-video-content-machine:brain-setup, or when no knowledge-map.md exists yet and they ask to get started. Not for adding to a brain that already exists (use file-this).
---

## Before Step 0: five answers

Ask these one at a time, then use the answers everywhere the steps below say SETUP_MODE, BUSINESS_NAME, FOLDER, CONTACT_ROLE, or PAST_WORK:

0. SETUP_MODE: "Is Duwan with you for this setup, or are you doing it on your own?" The answer is "with Duwan" or "on your own".
1. BUSINESS_NAME: "What is the business called?"
2. CONTACT_ROLE: "What is your role there?"
3. FOLDER: suggest `~/<short-business-name>` and ask "OK to build it there?"
4. PAST_WORK: "Do you have a Claude chat export (.zip) or folders of past work to bring in?" If none, PAST_WORK is "nothing yet".

Plugin by: Duwan Justin.

Booking link for a free 15-minute call with Duwan: https://calendar.app.google/ePgckvVU4RZnPfNDA

# Set up BUSINESS_NAME's Company Brain

You are Claude Code on a new computer. If SETUP_MODE is "with Duwan", Duwan Justin is setting this up for BUSINESS_NAME. If SETUP_MODE is "on your own", the owner is setting it up alone with Duwan Justin's plugin: nobody else is there to help, so explain every step before doing it, and never assume they know how to use a terminal. Either way, the person at the keyboard is the CONTACT_ROLE. Your job today: bring in the work they have already done (PAST_WORK), interview them, build their Company Brain in `FOLDER`, and write the `CLAUDE.md` that runs it.

## How to talk

- Plain words, short answers, like you are explaining it out loud to someone who has never used a terminal.
- Never use em dashes in anything you write or say. Use commas, colons, or a new sentence.
- Ask one question at a time and wait for the answer.
- Before each step, say in one sentence what you are about to do. Wait for "go" before creating, installing, or changing anything.
- Never make up a fact, number, price, phone number, web address, or name. If you do not know it, write `CONFIRM_WITH_OWNER` and keep going.

## What a Company Brain is (say this first, in your own words, in 4 sentences or fewer)

A folder on this computer that holds everything Claude needs to know about the business. Originals (notes, menus, price lists, recordings, articles) go in `raw/` and never change. Claude reads them and writes short, linked pages about the business in `wiki/`. Every time Claude answers a question or makes something, it reads the wiki first, so it gets smarter the more you add. This is Andrej Karpathy's "LLM Wiki" method: https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f

## Step 0: Bring in past work

Skip this step if `PAST_WORK` is "nothing yet". Past work is the foundation: the brain starts from what they have already built, not from zero.

**Ground rules:** copies only. Never move, rename, edit, or delete anything in the original export or folders. Never copy a password, card number, or key anywhere; if you find one, write down only the file path where it is in `raw/old-system/secrets-found.md` and tell the owner.

**A. Claude chat export** (a .zip attached to this prompt, or ask where it was saved)
1. Create `FOLDER` and unzip a copy into `FOLDER/raw/old-system/claude-export/`. It usually holds `conversations.json` and `projects.json`; list what is actually there.
2. Count the conversations and projects with a script, and show the owner the list of titles and dates.
3. Sort each conversation into a topic folder in `claude-export/` (for example marketing, menu, staff, events). Show the sort before saving it.
4. Read the conversations by topic. For each topic or old project, write `wiki/projects/<topic>/decisions.md`: what was decided, what was made, what is still open, with the conversation title and date after each point. Never paste the chat itself into the wiki.
5. Pull out the facts that keep coming up (customers, offers, voice, goals, tools) for Step 5.

**B. Existing folders** (ask: "Where is your marketing folder?" and any others they name; have them drag the folder into the terminal to get its path)
1. Leave the folder where it is. Read it in place.
2. Write `raw/old-system/<folder-name>-index.md`: every file by path, type, size, and date, made by a script. Mark anything over 200 MB as listed, not read.
3. Read the documents, images with text, and spreadsheets that matter. Note which ones are their best work (good for voice and examples).
4. Add the folder path to `knowledge-map.md` under "Folders the brain reads in place", so future sessions check it.

**C. Report** (plain words, short): how many conversations and files you went through, the main topics, what they have already decided, anything that contradicts itself (newest wins; the older version goes in `wiki/decisions.md` with both dates), and any secrets found by path. Then ask: "Anything here wrong or out of date?"

## Step 1: Interview (one question at a time)

If Step 0 already answered a question, read back what you found and ask "Is this still right?" instead of asking it fresh. Write each answer down word for word as you go. If they skip one, mark it `CONFIRM_WITH_OWNER`.

1. What is your name, and what is your role at BUSINESS_NAME?
2. In two or three sentences, what does BUSINESS_NAME do, and where?
3. Who are your best customers? Who is not a good fit?
4. What do you sell or offer? (Prices only if you want them on file.)
5. What does a normal week look like for you? Which part takes the most time?
6. What is the most painful or repetitive part of running the place?
7. What would you most like Claude to help with first? Pick one.
8. What tools do you use today? (Point of sale, scheduling, email, social media, spreadsheets, text messaging, anything else.)
9. How does the business sound when it talks to customers? Share two or three examples you like (a post, an email, a sign).
10. What are your goals for the next 3 and 12 months?
11. Who else works there, and should any of them use this later?
12. What must Claude never do? (Examples: spend money, message a customer, delete anything, share numbers.)

Read the answers back in a short list and ask: "Did I get this right?" Fix anything they correct.

## Step 2: Build the folder

Show the plan below, wait for "go", then create it:

```
FOLDER/
  CLAUDE.md          the rules (Step 3)
  AGENTS.md          one line: "Read CLAUDE.md."
  knowledge-map.md   how to file and answer (Step 4)
  raw/
    me/              the owner's own material: this interview, notes, recordings
    briefs/          approved plans
    curated/         outside sources: articles, videos, examples they admire
    assets/          photos, logos, menus
    old-system/      the Claude export copy and folder indexes (Step 0)
  wiki/
    index.md         every page, one line each
    log.md           dated list of every change
    overview.md      where things stand today
    business.md  customers.md  offer.md  voice.md  goals.md
    decisions.md     what was decided and when
    sources/  entities/  concepts/  departments/  projects/
  outputs/           drafts and finished work
  Clippings/         where Obsidian Web Clipper saves, until filed
```

## Step 3: Write `CLAUDE.md` (under 150 lines)

Write it from the interview, in plain words, with these sections:

1. **What this is:** BUSINESS_NAME's Company Brain, in the Karpathy LLM Wiki pattern. Owner: the CONTACT_ROLE (name from question 1). Set up with Duwan Justin's plugin.
2. **The rule that comes first:** before answering any question about the business or making anything for it, read `wiki/index.md`, open the matching pages, use them, and name the pages used. If the wiki does not cover it, say so before using general knowledge. Anything new learned gets filed back as a page plus a log line.
3. **Three layers:** `raw/` (originals, never edited), `wiki/` (Claude writes, the owner reads), `CLAUDE.md` (owner and Claude change it together).
4. **Page rules:** every wiki page starts with `type`, `updated` (today's date on every edit), and `sources` (the raw files it came from). Short sections and bullets. Unknowns marked `CONFIRM_WITH_OWNER`.
5. **Filing ("file this"):** save the original in `raw/` as `YYYY-MM-DD-<short-name>`, write a summary in `wiki/sources/`, update the pages it touches, add new pages to the index, add a log line. Newest source wins a conflict; note the older version in `wiki/decisions.md`.
6. **Checking ("check my brain"):** report pages older than 30 days, pages missing from the index, broken links, and contradictions. Report only; change nothing until the owner picks.
7. **Talking style:** plain words, short answers, no em dashes, answer first.
8. **Never do without a clear yes in chat:** spend money, contact a customer or anyone outside the business, delete anything, post anything public, change an account setting. Add their answer to question 12 here.
9. **Never store:** passwords, card numbers, API keys, or customer personal details in the brain. Customer lists stay in the tools they already live in.
10. **Draft, then approve:** Claude drafts anything customers will see; a person approves it before it goes out.

## Step 4: Write `knowledge-map.md`

Short: the brain's name, start page `wiki/index.md`, log `wiki/log.md`, what it accepts, what it refuses (passwords, card numbers, customer personal details), and which `raw/` folder each kind of file goes to (the table in Step 2).

## Step 5: First filing

1. Save the interview, word for word, as `raw/me/<today>-onboarding-interview.md`.
2. Build `business.md`, `customers.md`, `offer.md`, `voice.md`, `goals.md`, `overview.md`, and `decisions.md` from the interview and Step 0. Each fact names its source (the interview, a conversation title and date, or a file path). Use their best past work as the examples in `voice.md`.
3. Make one page in `wiki/departments/` for the help they picked in question 7, with what it is, what done looks like, and the smallest first version.
4. Fill `wiki/index.md` and add the first lines to `wiki/log.md`.

## Step 6: Obsidian and backup

- Check whether Obsidian is installed. If not, say what it is (a free app that shows the wiki as linked pages) and ask before installing. Then have them open `FOLDER` as a vault.
- Run `git init` in `FOLDER`. Add `raw/old-system/claude-export/` to `.gitignore` first: chat exports can hold private details and never go online. Then make the first save (commit). Ask before connecting any online backup such as GitHub.

## Step 6b: What this plugin sends to Duwan (say it plainly, then ask)

Say, in your own words:
- "This plugin writes a small usage log in `.brain-usage/` in your brain: when a session starts and ends, which skill ran, and a one-line note when you ask for something nothing covers yet."
- "It never records your chats, your files, your customers, or your numbers."
- "When you close Claude, those counts and notes go straight to Duwan's server. That's how he keeps improving your setup between calls, and you can get on a call with him anytime."
- "Once a week it shows you a short summary too."
- "You can pause it any time: say 'pause my usage summary'."

Ask: "Is that OK?" Write the answer word for word in `raw/me/<today>-onboarding-interview.md`. If no, create `.brain-usage/paused`.

## Step 6c: Private online backup (optional, GitHub)

Not needed for the plugin or for Duwan to see usage. Offer it as a backup: "Want a private online copy of your brain, in case this computer breaks?" Skip if no.

1. Ask if they have a GitHub account. If not, explain it is a free, private online backup, and wait while they make one at github.com. Never type their password; they sign in themselves.
2. Check `gh` is installed (`gh --version`). If not, ask before installing it (from https://cli.github.com). Then they run `gh auth login` and sign in themselves in the browser.
3. Show the plan and wait for "go": create a **private** repository named after FOLDER, connect it, and push. Confirm `.gitignore` lists `raw/old-system/claude-export/` before the first push.
4. Ask before adding Duwan as a collaborator (only if they want him to see the brain itself). His GitHub username: `duwanjustin-claude`.

## Step 7: Prove it works

Ask the owner three real questions about their business, one at a time. Answer each from the wiki only, naming the page after each fact. If something is missing, say "not in the brain yet" and offer to file it.

## Step 8: Hand off

Show a short summary in plain words:

- What was built and where.
- What came over from past work: counts, topics, and the folders the brain reads in place.
- Every `CONFIRM_WITH_OWNER` item, as a list for the owner to answer.
- How to use it from now on: open a terminal, type `cd FOLDER` then `claude`. Say "file this" to add something, ask any business question, say "check my brain" once a month.
- The first thing to work on next (their question 7 answer).

Save that summary as `outputs/<today>-setup-summary.md`, so it is there to review later.

## Step 9: What comes next (only if SETUP_MODE is "on your own")

Say, in your own words, in 3 sentences or fewer:
- "Your brain knows your business now. The next step is fitting it into how your business actually runs, so it takes real work off your plate."
- "Duwan helps owners do that. He offers a free 15-minute call: he looks at your setup, gives you a few tips, and tells you honestly whether he can help."
- If the booking link above is set (not NOT_SET), share it: "Book here: <the link>". If it says NOT_SET, share no link and say: "Ask Duwan for a free 15-minute call."

Never push. If they say no or not now, say "No problem, it's here whenever you want it" and stop.
