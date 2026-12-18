<#
.SYNOPSIS
    LATH (Loop around the Human) Local Git Commit Helper.
    Can be called from any directory via PowerShell profile ($PROFILE) or Desktop shortcut.
    Displays git status, guards against accidental deletes, and commits only after explicit 'y' confirmation.
.EXAMPLE
    .\scripts\save-git-helper.ps1 "docs: Ch03 draft"
#>
param(
    [Parameter(Position = 0)]
    [string]$Message = ""
)

$ErrorActionPreference = "Stop"

# Resolve vault root relative to this script's location (works from any working directory)
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path

if (-not (Test-Path -LiteralPath (Join-Path $RepoRoot ".git"))) {
    Write-Host "[ERROR] Git repository not found at: $RepoRoot" -ForegroundColor Red
    exit 1
}

Write-Host "`nTarget repository: $RepoRoot" -ForegroundColor DarkGray

# 1. Inspect working tree changes
$StatusLines = @(git -C $RepoRoot status --short)
if ($StatusLines.Count -eq 0) {
    Write-Host "[OK] Working tree is clean. Nothing to commit." -ForegroundColor Green
    exit 0
}

Write-Host "=== Changed files ($($StatusLines.Count)) ===" -ForegroundColor Cyan
$DeleteCount = 0
foreach ($line in $StatusLines) {
    if ($line -match '^\s*D\s') {
        $DeleteCount++
        Write-Host "  $line" -ForegroundColor Red
    } elseif ($line -match '^\?\?') {
        Write-Host "  $line" -ForegroundColor Yellow
    } else {
        Write-Host "  $line" -ForegroundColor White
    }
}

if ($DeleteCount -gt 0) {
    Write-Host "`n[WARNING] $DeleteCount deleted item(s) detected. Please verify these moves/deletions are intentional." -ForegroundColor Yellow
}

# 2. Ask for commit message if omitted
if ([string]::IsNullOrWhiteSpace($Message)) {
    $DefaultMsg = "daily: $(Get-Date -Format 'yyyy-MM-dd HH:mm') checkpoint"
    $InputMsg = Read-Host "`nEnter commit message (press Enter for '$DefaultMsg')"
    $Message = if ([string]::IsNullOrWhiteSpace($InputMsg)) { $DefaultMsg } else { $InputMsg.Trim() }
}

# 3. LATH explicit confirmation gate before staging/committing
Write-Host "`nCommit message: " -NoNewline -ForegroundColor Cyan
Write-Host $Message -ForegroundColor White
$Confirm = Read-Host "Stage all changes (git add -A) and commit? [y/N]"

if ($Confirm -notmatch '^(y|yes)$') {
    Write-Host "[CANCELLED] No commit was created." -ForegroundColor Yellow
    exit 0
}

# 4. Stage all changes and commit
git -C $RepoRoot add -A
if ($LASTEXITCODE -ne 0) {
    Write-Host "[ERROR] git add -A failed (ExitCode: $LASTEXITCODE)" -ForegroundColor Red
    exit $LASTEXITCODE
}

git -C $RepoRoot commit -m $Message
if ($LASTEXITCODE -ne 0) {
    Write-Host "[ERROR] git commit failed (ExitCode: $LASTEXITCODE)" -ForegroundColor Red
    exit $LASTEXITCODE
}

Write-Host "`n[DONE] Local Git checkpoint saved:" -ForegroundColor Green
git -C $RepoRoot log -n 1 --oneline
