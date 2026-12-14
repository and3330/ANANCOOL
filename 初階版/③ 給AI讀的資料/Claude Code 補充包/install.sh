#!/usr/bin/env bash
# Grok Bot 員工包・初階版 Claude Code 補充包：安裝腳本（Mac / Linux）
# 只做一件事：把技能和子代理複製到正確的資料夾。
# 不會覆蓋已經有的檔案，不會刪任何東西，不會連網路。

set -u
HERE="$(cd "$(dirname "$0")" && pwd)"
SKILL_SRC="$HERE/skills"
AGENT_SRC="$HERE/.claude/agents"
SKILL_DST="$HOME/.claude/skills"
AGENT_DST="$HOME/.claude/agents"

echo "=============================================="
echo " Claude Code 補充包 安裝腳本"
echo "=============================================="
echo "這個腳本會："
echo "  1. 把 skills/ 裡的技能，複製到 $SKILL_DST"
echo "  2. （你選要才做）把員工（子代理）複製到 $AGENT_DST"
echo "已經有同名的技能或員工，會直接跳過，不會蓋掉。"
echo

if [ ! -d "$SKILL_SRC" ]; then
  echo "找不到 skills 資料夾。請確認你是在補充包的資料夾裡執行這個腳本。"
  exit 1
fi

printf "要開始嗎？請輸入 y 再按 Enter（其他鍵就取消）： "
read -r ans
case "$ans" in
  y|Y) ;;
  *) echo "已取消，什麼都沒有改。"; exit 0 ;;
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
echo "技能：新複製 $copied 個，跳過 $skipped 個（已經有了，沒有蓋掉）。"
[ -n "$skipped_names" ] && echo "  跳過的技能：$skipped_names"
[ -n "$skipped_names" ] && echo "  提醒：Claude Code 會用你原本那一份。想換成新的，請自己決定要不要手動處理。"

echo
echo "員工（子代理）已經放在這個資料夾的 .claude/agents/ 裡。"
echo "只要在這個資料夾打開 Claude Code，就叫得到員工，不用另外複製。"
printf "要不要也複製到 %s，讓每個資料夾都叫得到？建議先不要。輸入 y 才複製： " "$AGENT_DST"
read -r ans2
case "$ans2" in
  y|Y)
    mkdir -p "$AGENT_DST"
    ac=0; as=0
    for f in "$AGENT_SRC"/*.md; do
      [ -f "$f" ] || continue
      n="$(basename "$f")"
      if [ -e "$AGENT_DST/$n" ]; then as=$((as+1)); echo "  跳過（已經有了）：$n"
      else cp "$f" "$AGENT_DST/$n" && ac=$((ac+1)); fi
    done
    echo "員工：新複製 $ac 位，跳過 $as 位。"
    ;;
  *) echo "好，員工留在這個資料夾就好。" ;;
esac

echo
echo "完成！下一步：在這個資料夾打開 Claude Code（打 claude），"
echo "貼上：請讀 AI帶我做-ClaudeCode.md，一步一步帶我做。"
