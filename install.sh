#!/bin/sh
# Mac / Linux: sh install.sh
set -e
cd "$(dirname "$0")"
for d in "$HOME/.claude/skills" "$HOME/.agents/skills" "$HOME/.gemini/config/skills"; do
  mkdir -p "$d"
  rm -rf "$d/korean-tts-script"
  cp -R skills/korean-tts-script "$d/"
  echo "설치: $d/korean-tts-script"
done
