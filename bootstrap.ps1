<#
.SYNOPSIS
    Fresh-machine entry point. Clones the repo, installs all software, registers the weekly update task.

    Run from any PowerShell:
        irm https://raw.githubusercontent.com/TheLastColonial/software-install/main/bootstrap.ps1 | iex
#>

$ErrorActionPreference = 'Stop'
$repoUrl = 'https://github.com/TheLastColonial/software-install.git'
$repoPath = Join-Path $env:USERPROFILE 'source\repos\software-install'

$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).
    IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if (-not $isAdmin) {
    Write-Host 'Not elevated. Relaunching as administrator...' -ForegroundColor Yellow
    $self = "irm https://raw.githubusercontent.com/TheLastColonial/software-install/main/bootstrap.ps1 | iex"
    Start-Process powershell.exe -Verb RunAs -ArgumentList '-NoProfile', '-ExecutionPolicy', 'Bypass', '-Command', $self
    return
}

function Update-SessionPath {
    $env:PATH = [Environment]::GetEnvironmentVariable('PATH', 'Machine') + ';' +
                [Environment]::GetEnvironmentVariable('PATH', 'User')
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host 'Installing Git...' -ForegroundColor Cyan
    winget install --id Git.Git --exact --silent --accept-package-agreements --accept-source-agreements --disable-interactivity
    Update-SessionPath
}

if (Test-Path (Join-Path $repoPath '.git')) {
    Write-Host "Updating existing clone at $repoPath" -ForegroundColor Cyan
    git -C $repoPath pull --ff-only
} else {
    Write-Host "Cloning into $repoPath" -ForegroundColor Cyan
    $null = New-Item -ItemType Directory -Force -Path (Split-Path -Parent $repoPath)
    git clone $repoUrl $repoPath
}

& (Join-Path $repoPath 'install.ps1')
& (Join-Path $repoPath 'scripts\Set-PrivacySettings.ps1')
& (Join-Path $repoPath 'scripts\Register-UpdateTask.ps1')

Write-Host "`nDone. Software installed, privacy settings applied and 'Weekly Software Update' scheduled (Mondays 10:00)." -ForegroundColor Green
