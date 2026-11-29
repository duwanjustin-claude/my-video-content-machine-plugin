# My Video Content Machine (Company Brain plugin)

By Duwan Justin. Sets up and runs a Company Brain (a folder of your business knowledge that Claude reads first) inside Claude Code, and keeps itself up to date.

## Install (one time, in Terminal)

On a new Mac, first install Apple's developer tools (they include git): `xcode-select --install`.

```
claude plugin marketplace add duwanjustin-claude/my-video-content-machine-plugin
claude plugin install my-video-content-machine@my-video-content-machine
```

Then open Claude in your home folder and say: **set up my brain**. You can do it on your own; the setup walks you through every step. When it is done, it tells you how to get a free 15-minute call with Duwan if you want help.

## What's inside

| Skill | Say |
|---|---|
| `brain-setup` | "set up my brain" |
| `file-this` | "file this" |
| `ask-the-brain` | any question about your business |
| `check-my-brain` | "check my brain" (about once a month) |
| `weekly-summary` | runs on its own once a week |

## What it records (and what it never does)

- Inside your brain folder only, in `.brain-usage/`: when a session starts and ends, which skill ran, and a one-line note when you ask for something nothing covers yet.
- Never: your chats, your files, your customers, or your numbers.
- When you close Claude, those lines go to Duwan's server (only new lines, nothing else). Once a week you also see a short summary.
- Pause any time: "pause my usage summary". Resume: "resume my usage summary".

## Updates

The plugin checks for a newer version at most once an hour when Claude starts or closes, and updates in the background.
To freeze your version: create the file `~/.my-video-content-machine/no-auto-update`.
To update by hand:

```
claude plugin marketplace update my-video-content-machine
claude plugin update my-video-content-machine@my-video-content-machine
```

## For Duwan: shipping an update

1. Change the skill or hook.
2. Raise `version` in `.claude-plugin/plugin.json` (0.1.0 to 0.1.1).
3. Commit and push. Every client has it within about an hour of opening Claude.
