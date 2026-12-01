#Requires -Version 5.1
<#
.SYNOPSIS
  Check Kio skills for structure and drift before installing.
.DESCRIPTION
  - SKILL.md frontmatter: name matches the folder, lowercase/hyphen, <= 64 chars; description 1..1024 chars
  - SKILL.md <= 500 lines
  - Paths cited as `references/...`, `templates/...`, `tests/...` exist inside the skill folder
  - Every T-<ROLE>-n in a skill's self-check table appears in tests/scenarios.md and tests/expected-behavior.md
  - "Resolve folder" steps 1-6 are identical in use-ba / use-sa / use-dev / use-qa and templates/note/README.md
  - Role skills use hyphenated IDs (D-1, not D1)
.PARAMETER KioRoot
  Kio repository root. Defaults to the parent of this script's folder.
#>
param(
  [string]$KioRoot = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = "Stop"
$KioRoot = (Resolve-Path -LiteralPath $KioRoot).Path
$skillsRoot = Join-Path $KioRoot "skills"
$roleSkills = @("use-ba", "use-sa", "use-dev", "use-qa")
$fail = 0
$ok = 0

function Fail([string]$Msg) {
  Write-Host "FAIL  $Msg" -ForegroundColor Red
  $script:fail++
}
function Pass([string]$Msg) {
  Write-Host "OK    $Msg"
  $script:ok++
}

function Read-Text([string]$Path) {
  return [System.IO.File]::ReadAllText($Path)
}

function Get-ResolveSteps([string]$Text) {
  $lines = $Text -split '\r?\n'
  $start = -1
  for ($i = 0; $i -lt $lines.Length; $i++) {
    if ($lines[$i] -match '^#{2,3} Resolve folder') { $start = $i; break }
  }
  if ($start -lt 0) { return $null }
  $steps = New-Object System.Collections.Generic.List[string]
  for ($i = $start + 1; $i -lt $lines.Length -and $steps.Count -lt 6; $i++) {
    if ($lines[$i] -match '^[1-6]\. ') { [void]$steps.Add($lines[$i].TrimEnd()) }
    elseif ($lines[$i] -match '^#') { break }
  }
  return ($steps -join "`n")
}

Write-Host "Kio check-skills → $KioRoot"
Write-Host ""

foreach ($dir in @(Get-ChildItem -LiteralPath $skillsRoot -Directory)) {
  $name = $dir.Name
  $skillMd = Join-Path $dir.FullName "SKILL.md"
  if (-not (Test-Path -LiteralPath $skillMd)) {
    Fail "$name has no SKILL.md"
    continue
  }
  $raw = Read-Text $skillMd
  $before = $script:fail

  if ($raw -notmatch '(?s)\A---\r?\n(.*?)\r?\n---\r?\n') {
    Fail "$name/SKILL.md missing YAML frontmatter"
    continue
  }
  $front = $Matches[1]
  $fmName = if ($front -match '(?m)^name:\s*(\S+)\s*$') { $Matches[1] } else { "" }
  if ($front -match '(?s)description:\s*>-?\r?\n(.*)$') {
    $desc = (($Matches[1] -split '\r?\n' | Where-Object { $_ -match '^\s+\S' } | ForEach-Object { $_.Trim() }) -join " ")
  } elseif ($front -match '(?m)^description:\s*(.+)$') {
    $desc = $Matches[1].Trim()
  } else {
    $desc = ""
  }
  if ($fmName -ne $name) { Fail "$name/SKILL.md name '$fmName' does not match folder" }
  if ($fmName -notmatch '^[a-z0-9-]{1,64}$') { Fail "$name/SKILL.md name must be lowercase letters, digits, hyphens, <= 64 chars" }
  if ($desc.Length -lt 1 -or $desc.Length -gt 1024) { Fail "$name/SKILL.md description length $($desc.Length) (must be 1..1024)" }

  $lineCount = ($raw -split '\r?\n').Length
  if ($lineCount -gt 500) { Fail "$name/SKILL.md has $lineCount lines (max 500; move detail to references/)" }

  $cited = [regex]::Matches($raw, '`((?:references|templates|tests)/[A-Za-z0-9._/-]+\.md)`') | ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique
  foreach ($rel in $cited) {
    if ($rel -like "templates/note/*") { continue }
    if (-not (Test-Path -LiteralPath (Join-Path $dir.FullName $rel))) { Fail "$name cites missing file: $rel" }
  }

  $testsDir = Join-Path $dir.FullName "tests"
  $selfCheck = [regex]::Matches($raw, '(?m)^\| (T-[A-Z]+-\d+[a-z]?) \|') | ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique
  if ($selfCheck.Count -gt 0) {
    foreach ($tf in @("scenarios.md", "expected-behavior.md")) {
      $tp = Join-Path $testsDir $tf
      if (-not (Test-Path -LiteralPath $tp)) { Fail "$name self-check has IDs but tests/$tf is missing"; continue }
      $tt = Read-Text $tp
      foreach ($id in $selfCheck) {
        if ($tt -notmatch ('\| ' + [regex]::Escape($id) + ' \|')) { Fail "$name $id missing from tests/$tf" }
      }
    }
  }

  if ($roleSkills -contains $name) {
    $files = @(Get-ChildItem -LiteralPath $dir.FullName -Recurse -File -Filter *.md)
    foreach ($f in $files) {
      $hits = [regex]::Matches((Read-Text $f.FullName), '\b(BO|BR|RULE|NFR|US|CR|A|Q|EX|D|ADR|DEV|BLK|BUG|GAP|CHG)\d+\b')
      foreach ($h in $hits) {
        $relPath = $f.FullName.Substring($dir.FullName.Length + 1)
        Fail "$name/$relPath unhyphenated ID '$($h.Value)' (write $($h.Groups[1].Value)-n)"
      }
    }
  }

  if ($script:fail -eq $before) { Pass "$name" }
}

$canonPath = Join-Path $KioRoot "templates\note\README.md"
$canon = if (Test-Path -LiteralPath $canonPath) { Get-ResolveSteps (Read-Text $canonPath) } else { $null }
if (-not $canon) {
  Fail "templates/note/README.md has no 'Resolve folder' steps 1-6"
} else {
  $before = $script:fail
  foreach ($r in $roleSkills) {
    $p = Join-Path $skillsRoot "$r\SKILL.md"
    if (-not (Test-Path -LiteralPath $p)) { continue }
    $steps = Get-ResolveSteps (Read-Text $p)
    if ($steps -ne $canon) { Fail "$r 'Resolve folder' steps 1-6 differ from templates/note/README.md" }
  }
  if ($script:fail -eq $before) { Pass "Resolve folder steps identical across role skills" }
}

Write-Host ""
Write-Host "Done. ok=$ok  fail=$fail"
if ($fail -gt 0) { exit 1 } else { exit 0 }
