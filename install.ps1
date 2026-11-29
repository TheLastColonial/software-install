#Requires -RunAsAdministrator
<#
.SYNOPSIS
    Installs every package in winget-packages.config and choco-packages.config.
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

function Install-Chocolatey {
    Write-Host 'Chocolatey not found. Installing...' -ForegroundColor Yellow
    Set-ExecutionPolicy Bypass -Scope Process -Force
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor 3072
    Invoke-Expression ((New-Object Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
    Update-SessionPath
}

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) { Install-Winget }
if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    throw 'winget installation failed. Install App Installer manually and re-run.'
}
Write-Host "winget: $(winget --version)" -ForegroundColor Green

if (-not (Get-Command choco -ErrorAction SilentlyContinue)) { Install-Chocolatey }
if (-not (Get-Command choco -ErrorAction SilentlyContinue)) {
    throw 'Chocolatey installation failed. Install it manually and re-run.'
}
Write-Host "choco: $(choco --version)" -ForegroundColor Green

$wingetConfig = Join-Path $repoRoot 'winget-packages.config'
$chocoConfig = Join-Path $repoRoot 'choco-packages.config'
foreach ($path in $wingetConfig, $chocoConfig) {
    if (-not (Test-Path $path)) { throw "Missing package list: $path" }
}

Write-Host "`nInstalling winget packages..." -ForegroundColor Cyan
winget import -i $wingetConfig --ignore-unavailable --accept-package-agreements --accept-source-agreements --disable-interactivity
$wingetExit = $LASTEXITCODE

Write-Host "`nInstalling Chocolatey packages..." -ForegroundColor Cyan
choco install $chocoConfig -y --no-progress
$chocoExit = $LASTEXITCODE

Write-Host "`nwinget exit code: $wingetExit | choco exit code: $chocoExit"
if ($chocoExit -notin 0, 1641, 3010) { exit $chocoExit }
