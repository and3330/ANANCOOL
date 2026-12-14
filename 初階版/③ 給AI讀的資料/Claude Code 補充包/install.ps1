# Grok Bot 員工包・初階版 Claude Code 補充包：安裝腳本（Windows）
# 只做一件事：把技能和子代理複製到正確的資料夾。
# 不會覆蓋已經有的檔案，不會刪任何東西，不會連網路。

$ErrorActionPreference = "Stop"
$Here = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillSrc = Join-Path $Here "skills"
$AgentSrc = Join-Path (Join-Path $Here ".claude") "agents"
$SkillDst = Join-Path (Join-Path $HOME ".claude") "skills"
$AgentDst = Join-Path (Join-Path $HOME ".claude") "agents"

Write-Host "=============================================="
Write-Host " Claude Code 補充包 安裝腳本"
Write-Host "=============================================="
Write-Host "這個腳本會："
Write-Host "  1. 把 skills 裡的技能，複製到 $SkillDst"
Write-Host "  2. （你選要才做）把員工（子代理）複製到 $AgentDst"
Write-Host "已經有同名的技能或員工，會直接跳過，不會蓋掉。"
Write-Host ""

if (-not (Test-Path -LiteralPath $SkillSrc -PathType Container)) {
  Write-Host "找不到 skills 資料夾。請確認你是在補充包的資料夾裡執行這個腳本。"
  exit 1
}

$ans = Read-Host "要開始嗎？請輸入 y 再按 Enter（其他鍵就取消）"
if ($ans -ne "y" -and $ans -ne "Y") { Write-Host "已取消，什麼都沒有改。"; exit 0 }

New-Item -ItemType Directory -Force -Path $SkillDst | Out-Null
$copied = 0; $skipped = @()
Get-ChildItem -LiteralPath $SkillSrc -Directory | ForEach-Object {
  $target = Join-Path $SkillDst $_.Name
  if (Test-Path -LiteralPath $target) { $skipped += $_.Name }
  else { Copy-Item -LiteralPath $_.FullName -Destination $target -Recurse; $copied++ }
}
Write-Host ""
Write-Host "技能：新複製 $copied 個，跳過 $($skipped.Count) 個（已經有了，沒有蓋掉）。"
if ($skipped.Count -gt 0) {
  Write-Host "  跳過的技能：$($skipped -join ', ')"
  Write-Host "  提醒：Claude Code 會用你原本那一份。想換成新的，請自己決定要不要手動處理。"
}

Write-Host ""
Write-Host "員工（子代理）已經放在這個資料夾的 .claude\agents 裡。"
Write-Host "只要在這個資料夾打開 Claude Code，就叫得到員工，不用另外複製。"
$ans2 = Read-Host "要不要也複製到 $AgentDst，讓每個資料夾都叫得到？建議先不要。輸入 y 才複製"
if ($ans2 -eq "y" -or $ans2 -eq "Y") {
  New-Item -ItemType Directory -Force -Path $AgentDst | Out-Null
  $ac = 0; $as = 0
  Get-ChildItem -LiteralPath $AgentSrc -Filter *.md -File | ForEach-Object {
    $t = Join-Path $AgentDst $_.Name
    if (Test-Path -LiteralPath $t) { $as++; Write-Host "  跳過（已經有了）：$($_.Name)" }
    else { Copy-Item -LiteralPath $_.FullName -Destination $t; $ac++ }
  }
  Write-Host "員工：新複製 $ac 位，跳過 $as 位。"
} else {
  Write-Host "好，員工留在這個資料夾就好。"
}

Write-Host ""
Write-Host "完成！下一步：在這個資料夾打開 Claude Code（打 claude），"
Write-Host "貼上：請讀 AI帶我做-ClaudeCode.md，一步一步帶我做。"
