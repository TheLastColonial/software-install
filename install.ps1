#Requires -RunAsAdministrator
<#
.SYNOPSIS
    Installs every package in winget-packages.config.
    Safe to re-run: already-installed packages are skipped.
#>

$ErrorActionPreference = 'Stop'
$repoRoot = $PSScriptRoot

function Update-SessionPath {
    $env:PATH = [Environment]::GetEnvironmentVariable('PATH', 'Machine') + ';' +
                [Environment]::GetEnvironmentVariable('PATH', 'User')
}

function Install-Winget {
    Write-Host 'winget not found. Registering App Installer...' -ForegroundColor Yellow
    Add-AppxPackage -RegisterByFamilyName -MainPackage Microsoft.DesktopAppInstaller_8wekyb3d8bbwe
    Update-SessionPath
}

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) { Install-Winget }
if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    throw 'winget installation failed. Install App Installer manually and re-run.'
}
Write-Host "winget: $(winget --version)" -ForegroundColor Green

$wingetConfig = Join-Path $repoRoot 'winget-packages.config'
if (-not (Test-Path $wingetConfig)) { throw "Missing package list: $wingetConfig" }

Write-Host "`nInstalling winget packages..." -ForegroundColor Cyan
winget import -i $wingetConfig --ignore-unavailable --accept-package-agreements --accept-source-agreements --disable-interactivity
$wingetExit = $LASTEXITCODE

Write-Host "`nwinget exit code: $wingetExit"
