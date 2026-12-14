# Grok Bot Employee Pack · Advanced — Claude Code add-on: install script (Windows)
# It does one thing: copy the skills and subagents into the right folders.
# It never overwrites existing files, never deletes anything and never goes online.

$ErrorActionPreference = "Stop"
$Here = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillSrc = Join-Path $Here "skills"
$AgentSrc = Join-Path (Join-Path $Here ".claude") "agents"
$SkillDst = Join-Path (Join-Path $HOME ".claude") "skills"
$AgentDst = Join-Path (Join-Path $HOME ".claude") "agents"

Write-Host "=============================================="
Write-Host " Claude Code add-on install script"
Write-Host "=============================================="
Write-Host "This script will:"
Write-Host "  1. Copy the skills in skills into $SkillDst"
Write-Host "  2. (only if you choose to) copy the employees (subagents) into $AgentDst"
Write-Host "Skills or employees that already exist with the same name are skipped, never overwritten."
Write-Host ""

if (-not (Test-Path -LiteralPath $SkillSrc -PathType Container)) {
  Write-Host "Can't find the skills folder. Make sure you run this script inside the add-on folder."
  exit 1
}

$ans = Read-Host "Start now? Type y and press Enter (anything else cancels)"
if ($ans -ne "y" -and $ans -ne "Y") { Write-Host "Cancelled. Nothing was changed."; exit 0 }

New-Item -ItemType Directory -Force -Path $SkillDst | Out-Null
$copied = 0; $skipped = @()
Get-ChildItem -LiteralPath $SkillSrc -Directory | ForEach-Object {
  $target = Join-Path $SkillDst $_.Name
  if (Test-Path -LiteralPath $target) { $skipped += $_.Name }
  else { Copy-Item -LiteralPath $_.FullName -Destination $target -Recurse; $copied++ }
}
Write-Host ""
Write-Host "Skills: $copied copied, $($skipped.Count) skipped (already there, not overwritten)."
if ($skipped.Count -gt 0) {
  Write-Host "  Skipped skills: $($skipped -join ', ')"
  Write-Host "  Note: Claude Code will use your existing copy. If you want the new one, decide for yourself whether to replace it by hand."
}

Write-Host ""
Write-Host "The employees (subagents) are already in this folder's .claude\agents."
Write-Host "Just open Claude Code in this folder and you can call them; no need to copy them."
$ans2 = Read-Host "Also copy them into $AgentDst so every folder can call them? We suggest not yet. Type y to copy"
if ($ans2 -eq "y" -or $ans2 -eq "Y") {
  New-Item -ItemType Directory -Force -Path $AgentDst | Out-Null
  $ac = 0; $as = 0
  Get-ChildItem -LiteralPath $AgentSrc -Filter *.md -File | ForEach-Object {
    $t = Join-Path $AgentDst $_.Name
    if (Test-Path -LiteralPath $t) { $as++; Write-Host "  Skipped (already there): $($_.Name)" }
    else { Copy-Item -LiteralPath $_.FullName -Destination $t; $ac++ }
  }
  Write-Host "Employees: $ac copied, $as skipped."
} else {
  Write-Host "OK, the employees stay in this folder."
}

Write-Host ""
Write-Host "Done! Next: open Claude Code in this folder (type claude),"
Write-Host "and paste: Read AI-guide-me-ClaudeCode.md and walk me through it one step at a time."
