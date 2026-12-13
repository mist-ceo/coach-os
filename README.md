# Coach OS

How to build the context system that makes an AI actually useful for a coaching or consulting business.

Not a prompt library. A folder on your Mac that Claude reads before it does anything, so every answer already knows your offer, your voice, your clients and the mistake you corrected last Tuesday.

This repo is the blueprint: the structure, the templates, the sync, and the discipline that keeps it true. The skills that run on top of it are at [mist-ceo/skills-kit](https://github.com/mist-ceo/skills-kit).

---

## Why this exists

Most people use AI by pasting context into a chat, getting something decent, and losing all of it when the chat ends. Next week they paste it again, slightly differently, and get a slightly different answer. Nothing compounds.

An OS fixes that with three ideas:

1. **One source of truth.** Every fact about the business lives in a file, not in a chat. Claude reads the file.
2. **A correction log.** Every time the output is wrong and you say why, that becomes a line in `MEMORY.md`. The same mistake cannot come back.
3. **The same depth for every client.** Each client gets an identical folder structure. No client is better served because they happened to be onboarded on a good week.

The third one is the point of this repo. Consistency is not a nice-to-have, it is the product.

---

## What you end up with

```
~/OS
├── CLAUDE.md              the first thing Claude reads, every session
├── MEMORY.md              the running log of corrections
├── context/               the business: founder, offer, ICP, voice, objections, stack
├── content/               the content rules every plan is built from
├── clients/               one folder per client, identical structure
│   ├── _TEMPLATE.md
│   └── <coach>/
├── skills/                reusable procedures, installed as slash commands
├── sops/                  written procedures for humans
├── scripts/               sync, publish, helpers
└── .claude/skills/        generated, do not edit
```

> **SCREENSHOT 1** , the OS folder open in Finder, top level, so the reader sees it is just folders.

---

## Build it

### Step 1: Make the folder and put it under git

```bash
mkdir -p ~/OS && cd ~/OS && git init
```

Then create a **private** repo and connect it. Private is not optional: this folder will hold client revenue, deal terms and personal notes.

```bash
gh repo create <your-name>/OS --private --source=. --remote=origin
```

> **SCREENSHOT 2** , the GitHub repo page showing the Private badge.

**Done when:** `git remote -v` prints your repo.

### Step 2: Drop in the templates

Copy everything from this repo's `templates/` into `~/OS`, then fill them in. Start with `CLAUDE.md` and `context/founder.md`. An afternoon, once.

```bash
cp -R templates/* ~/OS/
cp -R scripts/* ~/OS/scripts/
```

**The order that works:** founder, business, icp, brand-voice, objections, content-principles, stack. Each one is easier once the one before it exists.

> **SCREENSHOT 3** , `CLAUDE.md` open in an editor, filled in, so the reader sees what "filled in" looks like.

**The mistake people make here:** writing these like marketing copy. They are briefing documents for a machine. Write the ugly, specific truth. "Leads say they feel stiff getting out of the car" beats "clients experience mobility limitations".

### Step 3: Point Claude at it

Open the Claude desktop app, click the `</>` icon, then **New**. Set the environment dropdown from Auto to **Local**. Click **Open folder**, choose `~/OS`, and **Trust** it.

> **SCREENSHOT 4** , the Code tab with the `</>` icon circled. Record this one as a GIF zooming into the icon.
> **SCREENSHOT 5** , the environment dropdown with Local circled. GIF, zooming into the Local row.
> **SCREENSHOT 6** , the Open folder dialog with the OS folder selected. GIF, zooming into the Trust button.

**Done when:** a Code session is open showing `OS` as the folder name.

### Step 4: Turn on autosync

Without this you will lose work and you will not notice for a week.

```bash
cp scripts/autosync.sh ~/OS/scripts/
cp scripts/com.example.os-autosync.plist ~/Library/LaunchAgents/
# edit the plist first: replace YOURNAME with your Mac username
launchctl load ~/Library/LaunchAgents/com.example.os-autosync.plist
```

It commits and pushes every 15 minutes.

> **SCREENSHOT 7** , the GitHub commit history showing a run of autosync commits, so the reader sees it working.

**Done when:** make a change, wait 15 minutes, see a commit appear on GitHub.

### Step 5: Install the skills

```bash
git clone https://github.com/mist-ceo/skills-kit.git ~/skills-kit && bash ~/skills-kit/setup.sh
```

Or keep your skills inside the OS at `~/OS/skills/` and run `bash scripts/sync-skills.sh` after every edit. That is the better long term home, because your skills should evolve with your context.

> **SCREENSHOT 8** , a Claude Code session with `/` typed and the skill list showing. GIF, zooming into the list as it opens.

---

## The client folder, which is the actual point

Every client gets the same folder. No exceptions, no "we will fill that in later".

```
clients/<coach>/
├── <coach>.md           the master file: deal, numbers, plan, dated history
├── icp.md               who their buyer is, in that buyer's words
├── belief-map.md        what their audience believes that is wrong
├── offer.md             what they sell and for how much
├── sales-calls/         every call, saved and graded
├── strategy-calls/      every call with you
└── assets/              screenshots, exports, their own material
```

`templates/clients/_TEMPLATE.md` is the master file. Copy it, rename it, fill it.

> **SCREENSHOT 9** , one client folder open, every file visible, names blurred.
> **SCREENSHOT 10** , a filled `<coach>.md` showing the Snapshot and Numbers sections, numbers blurred.

### Build it in this order

Each one reads the one before it. Skipping ahead produces generic work.

| # | File | Built from | Why it has to come first |
|---|---|---|---|
| 1 | `<coach>.md` | The deal, the intake, your notes | Nothing else makes sense without the deal and the numbers |
| 2 | `icp.md` | Their intake, their DMs, their call recordings | Every other file is aimed at this person |
| 3 | `belief-map.md` | The ICP plus their own content | Content is just belief shifting. No map, no content |
| 4 | `offer.md` | ICP plus belief map | The offer answers the beliefs |

**There is deliberately no content plan file.** A posting plan written by an AI is not worth sending. The belief map tells you the angles, then the plan gets built with the coach in the room. Use the AI to spot patterns in what they already post, not to write the calendar.

> **SCREENSHOT 11** , the four files side by side in an editor, showing the chain.

### The rule that keeps it honest

**Anything written by an automation is "pending" until a human confirms it.** Put it in a `## Pending (unconfirmed)` section at the bottom of the master file. The owner says "confirm", and only then does it move up into the real fields. Without this rule the OS slowly fills with things that sounded true.

---

## MEMORY.md, the file that does the work

This is the difference between an OS and a folder of documents.

Every time the output is wrong and you explain why, that explanation becomes an entry. Dated. With the reason.

```
## 2026-12-10 Ad copy uses the lead's own words
I called a word coach-speak and rewrote it. It was the word leads actually
use in the DMs. Check the real chats before deciding a word is jargon.
```

Rules that make it work:

- **Write it the moment it happens**, not at the end of the week.
- **Include the why.** A rule without a reason gets ignored the first time it is inconvenient.
- **Keep it in one file until it gets unwieldy**, then split by topic and index it.
- **Read it at the start of every session.** Put that instruction in `CLAUDE.md`.

> **SCREENSHOT 12** , MEMORY.md open, showing a run of dated entries.

After a few months this file is worth more than everything else in the OS combined. It is the only part nobody else can copy.

---

## Publishing parts of it

You will want to hand pieces to clients or a team without handing over everything. The pattern:

1. Keep a staging folder in the OS, for example `client-kit/`.
2. A publish script copies it to its own repo and pushes.
3. **A leak guard runs first and blocks the push** if a client name, a real email, a Drive link, a credential or an em dash is in it.
4. Autosync runs the publish script, so the repo is always current.

`scripts/publish-guard-example.sh` is the template. Adjust the name list, never delete the guard. It will catch you, and the one time it catches you is worth every false positive.

> **SCREENSHOT 13** , the publish log showing a BLOCKED line, so the reader sees the guard working. GIF, zooming into the BLOCKED line.

---

## Recording your own walkthrough

`scripts/make-gif.sh` records a screen region and eases into whatever you are clicking, which is how the GIF slots in this guide get filled. Point it at a region, give it the hotspot, perform the click slowly. `SCREENSHOTS.md` has the full list and the arguments.

## The discipline, which is the hard part

The structure takes an afternoon. Keeping it true is the job.

- **Update the client file the same day something changes.** A stale file is worse than no file, because it is believed.
- **Never let two clients drift apart in depth.** If one has a belief map and another does not, fix it before building anything new.
- **When you correct the AI, write it down.** Every single time.
- **If you do something by hand twice, it is a skill you have not written yet.**
- **Delete aggressively.** An archive folder nobody opens is fine. A half-true file in `clients/` is not.

---

## Honest limits

- This is built for a Mac, Claude Code, and a GitHub account. The ideas port anywhere, the scripts do not.
- Filling in `context/` properly is the whole game and it is genuinely a few hours of thinking. There is no shortcut and no template that does it for you.
- The screenshots and GIFs in this repo are slots, not images. See `SCREENSHOTS.md` for the capture list and the recorder script. Nothing here is a fabricated capture.
- None of this makes the work good. It makes the work consistent. Good is still on you.

## Licence

MIT. Take it, change it, ship it.
