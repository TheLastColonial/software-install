#Requires -RunAsAdministrator
<#
.SYNOPSIS
    Registers (or replaces) the "Weekly Software Update" scheduled task from
    tasks\Weekly-Software-Update.xml. Runs Mondays 10:00 as the current user, elevated.
#>

$ErrorActionPreference = 'Stop'
$taskName = 'Weekly Software Update'
$repoRoot = Split-Path -Parent $PSScriptRoot
$templatePath = Join-Path $repoRoot 'tasks\Weekly-Software-Update.xml'
$currentUser = [Security.Principal.WindowsIdentity]::GetCurrent().Name

$xml = (Get-Content $templatePath -Raw).Replace('__USER__', $currentUser).Replace('__REPO__', $repoRoot)

Register-ScheduledTask -TaskName $taskName -Xml $xml -Force | Out-Null

$info = Get-ScheduledTask -TaskName $taskName
Write-Host "Registered '$taskName' for $currentUser (state: $($info.State))." -ForegroundColor Green
