#!/bin/bash
# Copies every skill in skills/ into .claude/skills/ so it works as a /command.
# Run after editing any skill: bash scripts/sync-skills.sh
cd "$(dirname "$0")/.." || exit 1
mkdir -p .claude/skills
for d in skills/*/; do
  n=$(basename "$d")
  [ -f "$d/SKILL.md" ] || continue
  rm -rf ".claude/skills/$n" && cp -R "$d" ".claude/skills/$n"
done
# drop commands whose skill was removed or archived
for d in .claude/skills/*/; do
  n=$(basename "$d"); [ -d "skills/$n" ] || rm -rf ".claude/skills/$n"
done
ls .claude/skills
