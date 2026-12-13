#!/bin/bash
# Saves and pushes any change in ~/OS to GitHub. Run by launchd every 15 minutes.
export PATH=/opt/homebrew/bin:/usr/bin:/bin
cd "$HOME/OS" || exit 0
git pull -q --rebase --autostash origin main 2>>"$HOME/OS/.git/autosync.log"
if [ -n "$(git status --porcelain)" ]; then
  git add -A
  git commit -q -m "autosync $(date '+%Y-%m-%d %H:%M')"
fi
git push -q origin main 2>>"$HOME/OS/.git/autosync.log"

# Add a line per kit you publish out of the OS, each with its own leak guard.
# bash "$HOME/OS/scripts/publish-team.sh" 2>>"$HOME/OS/.git/autosync.log"
