#!/usr/bin/env bash
# Grok Bot Employee Pack · Advanced — Claude Code add-on: install script (Mac / Linux)
# It does one thing: copy the skills and subagents into the right folders.
# It never overwrites existing files, never deletes anything and never goes online.

set -u
HERE="$(cd "$(dirname "$0")" && pwd)"
SKILL_SRC="$HERE/skills"
AGENT_SRC="$HERE/.claude/agents"
SKILL_DST="$HOME/.claude/skills"
AGENT_DST="$HOME/.claude/agents"

echo "=============================================="
echo " Claude Code add-on install script"
echo "=============================================="
echo "This script will:"
echo "  1. Copy the skills in skills/ into $SKILL_DST"
echo "  2. (only if you choose to) copy the employees (subagents) into $AGENT_DST"
echo "Skills or employees that already exist with the same name are skipped, never overwritten."
echo

if [ ! -d "$SKILL_SRC" ]; then
  echo "Can't find the skills folder. Make sure you run this script inside the add-on folder."
  exit 1
fi

printf "Start now? Type y and press Enter (anything else cancels): "
read -r ans
case "$ans" in
  y|Y) ;;
  *) echo "Cancelled. Nothing was changed."; exit 0 ;;
esac

mkdir -p "$SKILL_DST"
copied=0; skipped=0; skipped_names=""
for d in "$SKILL_SRC"/*/; do
  [ -d "$d" ] || continue
  name="$(basename "$d")"
  if [ -e "$SKILL_DST/$name" ]; then
    skipped=$((skipped+1)); skipped_names="$skipped_names $name"
  else
    cp -R "$d" "$SKILL_DST/$name" && copied=$((copied+1))
  fi
done
echo
echo "Skills: $copied copied, $skipped skipped (already there, not overwritten)."
[ -n "$skipped_names" ] && echo "  Skipped skills:$skipped_names"
[ -n "$skipped_names" ] && echo "  Note: Claude Code will use your existing copy. If you want the new one, decide for yourself whether to replace it by hand."

echo
echo "The employees (subagents) are already in this folder's .claude/agents/."
echo "Just open Claude Code in this folder and you can call them; no need to copy them."
printf "Also copy them into %s so every folder can call them? We suggest not yet. Type y to copy: " "$AGENT_DST"
read -r ans2
case "$ans2" in
  y|Y)
    mkdir -p "$AGENT_DST"
    ac=0; as=0
    for f in "$AGENT_SRC"/*.md; do
      [ -f "$f" ] || continue
      n="$(basename "$f")"
      if [ -e "$AGENT_DST/$n" ]; then as=$((as+1)); echo "  Skipped (already there): $n"
      else cp "$f" "$AGENT_DST/$n" && ac=$((ac+1)); fi
    done
    echo "Employees: $ac copied, $as skipped."
    ;;
  *) echo "OK, the employees stay in this folder." ;;
esac

echo
echo "Done! Next: open Claude Code in this folder (type claude),"
echo "and paste: Read AI-guide-me-ClaudeCode.md and walk me through it one step at a time."
