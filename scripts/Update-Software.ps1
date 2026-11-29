#Requires -RunAsAdministrator
<#
.SYNOPSIS
    Weekly update: pull this repo, then upgrade everything via winget and Chocolatey.
    Logs to C:\ProgramData\software-install\logs. Failures are logged, never fatal.
#>

$ErrorActionPreference = 'Continue'
$repoRoot = Split-Path -Parent $PSScriptRoot
$logDir = 'C:\ProgramData\software-install\logs'
$null = New-Item -ItemType Directory -Force -Path $logDir

Get-ChildItem $logDir -Filter 'update-*.log' |
    Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-90) } |
    Remove-Item -Force

Start-Transcript -Path (Join-Path $logDir ("update-{0:yyyy-MM-dd-HHmm}.log" -f (Get-Date))) | Out-Null

try {
    Write-Host "== git pull ($repoRoot) =="
    if (Get-Command git -ErrorAction SilentlyContinue) {
        git -C $repoRoot pull --ff-only
        if ($LASTEXITCODE -ne 0) { Write-Warning "git pull failed (exit $LASTEXITCODE); continuing." }
    } else {
        Write-Warning 'git not found; skipping repo pull.'
    }

    Write-Host "`n== winget upgrade --all =="
    if (Get-Command winget -ErrorAction SilentlyContinue) {
        winget upgrade --all --silent --accept-package-agreements --accept-source-agreements --disable-interactivity
        if ($LASTEXITCODE -ne 0) { Write-Warning "winget exited with $LASTEXITCODE." }
    } else {
        Write-Warning 'winget not found; skipping.'
    }

    Write-Host "`n== choco upgrade all =="
    if (Get-Command choco -ErrorAction SilentlyContinue) {
        choco upgrade all -y --no-progress
        if ($LASTEXITCODE -notin 0, 1641, 3010) { Write-Warning "choco exited with $LASTEXITCODE." }
    } else {
        Write-Warning 'choco not found; skipping.'
    }
}
finally {
    Stop-Transcript | Out-Null
}
