# Capture list

The README has 13 numbered slots. None are filled yet, because a faked screenshot is worse than no screenshot.

**GIF where the reader needs to find something. Still where they just need to see a result.** A GIF that zooms into the thing you click answers "where exactly" in a way an arrow on a still never does.

`scripts/make-gif.sh` records a region and eases into a hotspot at 1.8x:

```bash
bash scripts/make-gif.sh 04-code-tab 8 0,0,1440,900 320,120
```

Arguments: output name, seconds, the region to record as `x,y,w,h`, and the point to zoom into as `zx,zy` relative to that region. Leave the zoom off for a plain GIF. It counts down three seconds so you can get your hands to the trackpad, then records. Output lands in `images/`.

**How to perform one.** Move slowly. Arrive at the control, pause a full second on it, then click. The pause is what makes the zoom readable. Eight seconds is plenty for one click; anything longer is a video, not a GIF.

**Getting the coordinates.** Take a still first with `cmd+shift+4`, which prints the pointer position as you drag. Note the corner of the region and the point you want to land on, then subtract.

## The 13

| # | File | Kind | What it shows | Zoom lands on | Black out |
|---|---|---|---|---|---|
| 1 | `01-finder-top-level` | still | The OS folder in Finder, list view | , | nothing |
| 2 | `02-github-private` | still | The repo page, Private badge visible | , | nothing |
| 3 | `03-claude-md` | still | `CLAUDE.md` filled in, scrolled to the rules | , | the client roster |
| 4 | `04-code-tab` | **gif** | Opening the Code tab in the Claude app | the `</>` icon | other session names |
| 5 | `05-local-dropdown` | **gif** | Opening the environment dropdown and picking Local | the Local row | nothing |
| 6 | `06-open-folder` | **gif** | Open folder, choosing OS, clicking Trust | the Trust button | other folder names |
| 7 | `07-autosync-commits` | still | A run of autosync commits on GitHub | , | commit messages naming a client |
| 8 | `08-slash-commands` | **gif** | Typing `/` and the skill list appearing | the list as it opens | nothing |
| 9 | `09-client-folder` | still | One client folder, all files visible | , | the folder name, the sidebar |
| 10 | `10-master-file` | still | A filled master file, Snapshot and Numbers | , | name, handle, every number, the deal |
| 11 | `11-four-files` | still | The four client files side by side | , | visible content, names |
| 12 | `12-memory` | still | MEMORY.md, a run of dated entries | , | any entry naming a client |
| 13 | `13-guard-blocked` | **gif** | Running the publish script, the guard blocking it | the BLOCKED line | the name that triggered it |

Five GIFs, eight stills. Those five are the steps where people get lost.

## Blacking out

**Stills:** Preview, select the region, Tools > Annotate > Rectangle, filled black. Not a blur. A blur on a short string like a handle can be reversed.

**GIFs:** do not try to black out a GIF frame by frame. Instead, set the window up clean before you record. Close the other sessions in the sidebar, collapse it, or record a narrower region that excludes it. The region argument is the privacy tool.

## Putting them in

Replace the `> **SCREENSHOT n**` line in the README with:

```markdown
![what it shows](images/04-code-tab.gif)
```

Keep each GIF under about 8MB or GitHub serves it slowly. If one is over, re-record shorter or drop FPS to 8 in the script.

## Worth doing as well

- One Loom through steps 1 to 5, end to end, twelve minutes, one take.
- One on the client folder: open a real one, talk through each file and why it exists in that order.
- One on MEMORY.md: a real correction happening, from wrong output to new entry.
