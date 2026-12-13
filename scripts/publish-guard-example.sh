#!/bin/bash
# Template for publishing part of your OS to a separate repo, public or private.
# One way only: the OS is the truth, the repo is a read and run copy.
# The guard blocks the push if anything private gets in. Adjust the lists, never delete the guard.
export PATH=/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin
OS="$HOME/OS"; SRC="$OS/<the folder you publish>"; LOG="$OS/.git/publish.log"
log() { echo "$(date '+%Y-%m-%d %H:%M') $1" >> "$LOG"; }
cd "$SRC" || exit 0
[ -d .git ] || exit 0

# every client first name and handle you have ever worked with, lowercase, pipe separated
NAMES='clientone|clienttwo|theirhandle'

fail=""
grep -rqniE "$NAMES" --exclude-dir=.git . && fail="client name"
grep -rhoE '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.(com|net|org)' --exclude-dir=.git . \
  | grep -qvE 'example\.com' && fail="real email"
grep -rqE 'docs\.google\.com|drive\.google\.com' --exclude-dir=.git . && fail="Drive link"
grep -rqE 'sk-[A-Za-z0-9]{20}|gho_[A-Za-z0-9]{10}|AIza[0-9A-Za-z_-]{30}' --exclude-dir=.git . && fail="credential"
grep -rq $'\xe2\x80\x94' --exclude-dir=.git . && fail="em dash"  # the escape keeps this file from matching itself

if [ -n "$fail" ]; then log "BLOCKED: $fail found, nothing pushed"; exit 1; fi

git add -A
git diff --cached --quiet && exit 0
git -c user.name="You" -c user.email="noreply@example.com" commit -q -m "update $(date '+%Y-%m-%d %H:%M')"
git push -q origin main 2>>"$LOG" && log "pushed" || log "push failed"
