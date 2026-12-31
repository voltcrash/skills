#!/usr/bin/env bash
# Copies every skill to ~/.agents/skills, which Codex reads directly, and links
# each one into Claude Code and Antigravity. Run it again to update.
set -euo pipefail
cd "$(dirname "$0")"

store=~/.agents/skills
link_dirs=(~/.claude/skills ~/.gemini/config/skills)

mkdir -p "$store" "${link_dirs[@]}"

for file in */SKILL.md; do
  skill=${file%/SKILL.md}
  rm -rf "${store:?}/$skill"
  cp -R "$skill" "$store/"
  echo "Installed $skill"

  for dir in "${link_dirs[@]}"; do
    link=$dir/$skill
    if [ "$link" -ef "$store/$skill" ]; then
      continue # already linked
    elif [ -e "$link" ]; then
      echo "  Skipped $link: something else is already there. Remove it and run this again to link it." >&2
    else
      ln -sfn "$store/$skill" "$link"
    fi
  done
done
