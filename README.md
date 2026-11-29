# Software Install

Winget and Chocolatey package lists for my personal Windows PC, plus a one-shot bootstrap and a weekly auto-update.

## Fresh machine (one command)

Run in PowerShell (it relaunches itself elevated):

```powershell
irm https://raw.githubusercontent.com/TheLastColonial/software-install/main/bootstrap.ps1 | iex
```

This installs Git, clones the repo to `%USERPROFILE%\source\repos\software-install`, installs everything in `winget-packages.config` and `choco-packages.config`, and registers the weekly update task.

## Repo layout

| Path | Purpose |
|---|---|
| `bootstrap.ps1` | Fresh-machine entry point (git, clone, install, schedule) |
| `install.ps1` | Installs winget and Chocolatey packages; re-runnable |
| `winget-packages.config` | Winget packages (`winget import` format) |
| `choco-packages.config` | Chocolatey-only packages (things winget does not cover) |
| `scripts/Update-Software.ps1` | Weekly job: `git pull`, `winget upgrade --all`, `choco upgrade all` |
| `scripts/Register-UpdateTask.ps1` | Registers the scheduled task from the XML template |
| `tasks/Weekly-Software-Update.xml` | Scheduled task definition |

## Weekly auto-update

Task **Weekly Software Update**: Mondays 10:00, runs elevated as the installing user (winget needs a user session, not SYSTEM). If the PC was off at 10:00 it runs at next opportunity. Two-hour time limit. Logs go to `C:\ProgramData\software-install\logs` (kept 90 days).

- Register or re-register: run `scripts\Register-UpdateTask.ps1` from an elevated PowerShell.
- Run now: `schtasks /run /tn "Weekly Software Update"`
- Disable: `Disable-ScheduledTask -TaskName "Weekly Software Update"`

## Packages

> Winget IDs reflect packages in `winget-packages.config`. Packages are managed by one tool each; the Chocolatey column below is for reference only unless listed in `choco-packages.config`.
### Available in Both Chocolatey and Winget

| Software | Chocolatey ID | Winget ID |
|---|---|---|
| .NET SDK 10 | `dotnet-10.0-sdk`, `dotnet-10.0-sdk-1xx`, `dotnet-10.0-sdk-2xx` | `Microsoft.DotNet.SDK.10` |
| Azure CLI | `azure-cli` | `Microsoft.AzureCLI` |
| Azure Functions Core Tools | `azure-functions-core-tools` | `Microsoft.Azure.FunctionsCoreTools` |
| Docker Desktop | `docker-desktop` | `Docker.DockerDesktop` |
| fzf | `fzf` | `junegunn.fzf` |
| NVM for Windows | `nvm`, `nvm.install` | `CoreyButler.NVMforWindows` |
| Obsidian | `obsidian` | `Obsidian.Obsidian` |
| Python 3.11 | `python311` | `Python.Python.3.11` |
| Python 3.12 | `python312` | `Python.Python.3.12` |
| Python 3.13 | `python313` | `Python.Python.3.13` |
| Python 3.14 | `python314` | `Python.Python.3.14` |
| ripgrep | `ripgrep` | `BurntSushi.ripgrep.MSVC` |
| TeamSpeak | `teamspeak` | `TeamSpeakSystems.TeamSpeakClient` |
| Terraform | `terraform` | `Hashicorp.Terraform` |
| VC++ Redist 2015+ | `vcredist140`, `vcredist2015` | `Microsoft.VCRedist.2015+.x64`, `Microsoft.VCRedist.2015+.x86` |
| Visual Studio Community 2026 | `visualstudio2026community` | `Microsoft.VisualStudio.Community` |
| VLC | `vlc`, `vlc.install` | `VideoLAN.VLC` |
| WinDirStat | `WinDirStat` | `WinDirStat.WinDirStat` |
| Windows Terminal | `microsoft-windows-terminal` | `Microsoft.WindowsTerminal` |

---

### Chocolatey Only

| Software | Chocolatey ID |
|---|---|
| Claude Code CLI | `claude-code` |
| Docker (engine) | `docker` |
| Docker CLI | `docker-cli` |
| .NET Framework | `dotnetfx` |
| .NET SDK (current) | `dotnet-sdk` |
| OpenCode | `opencode` |
| Python (generic) | `python`, `python3` |
| unzip | `unzip` |
| Visual Studio Installer | `visualstudio-installer` |
| Windows KB Patches | `KB2919355`, `KB2919442`, `KB2999226`, `KB3033929`, `KB3035131` |

---

### Winget Only

#### Development & Tools

| Software | Winget ID |
|---|---|
| AWS CLI | `Amazon.AWSCLI` |
| Git | `Git.Git` |
| LM Studio | `ElementLabs.LMStudio` |
| Node.js LTS | `OpenJS.NodeJS.LTS` |
| Oh My Posh | `JanDeDobbeleer.OhMyPosh` |
| Bun | `Oven-sh.Bun` |
| Claude (desktop) | `Anthropic.Claude` |
| Claude Code | `Anthropic.ClaudeCode` |
| jq | `jqlang.jq` |
| Ollama | `Ollama.Ollama` |
| OpenTofu | `OpenTofu.Tofu` |
| Postman | `Postman.Postman` |
| PowerShell | `Microsoft.PowerShell` |
| Python Launcher | `Python.Launcher` |
| Rust (rustup) | `Rustlang.Rustup` |
| Visual Studio Code | `Microsoft.VisualStudioCode` |
| Web Deploy | `Microsoft.WebDeploy` |

#### VC++ Redistributables (Winget)

| Software | Winget ID |
|---|---|
| VCLibs Desktop 14 | `Microsoft.VCLibs.Desktop.14` |

#### Gaming Platforms

| Software | Winget ID |
|---|---|
| Meta Oculus | `Meta.Oculus` |
| Paradox Launcher | `ParadoxInteractive.ParadoxLauncher` |
| Rockstar Games Launcher | `RockstarGames.Launcher` |
| Steam | `Valve.Steam` |
| Ubisoft Connect | `Ubisoft.Connect` |
| VASSAL | `vassalengine.VASSAL` |

#### Productivity & Utilities

| Software | Winget ID |
|---|---|
| 7-Zip | `7zip.7zip` |
| CLR Types for SQL Server 2019 | `Microsoft.CLRTypesSQLServer.2019` |
| Core Temp | `ALCPU.CoreTemp` |
| Google Chrome | `Google.Chrome.EXE` |
| Google Drive | `Google.GoogleDrive` |
| Microsoft Edge | `Microsoft.Edge` |
| Microsoft Outlook | `Microsoft.Outlook` |
| Microsoft Teams | `Microsoft.Teams` |
| NVIDIA PhysX | `Nvidia.PhysX` |
| ODBC Driver 17 for SQL Server | `Microsoft.msodbcsql.17` |
| Spotify | `Spotify.Spotify` |
| Windows Subsystem for Linux | `Microsoft.WSL` |
| Zip (GnuWin32) | `GnuWin32.Zip` |

#### Windows System Components

| Software | Winget ID |
|---|---|
| App Installer | `Microsoft.AppInstaller` |
| UI XAML 2.7 | `Microsoft.UI.Xaml.2.7` |
| UI XAML 2.8 | `Microsoft.UI.Xaml.2.8` |

---

## Manual Install Only

The following software from `winget-failed-export.md` is not available through either Chocolatey or Winget and requires manual installation.

### Games

Most require installation via Steam, GOG, Epic Games, or a publisher's own launcher.

| Software | Platform |
|---|---|
| 112 Operator | Steam |
| Air Defender | Steam |
| Armored Brigade II | Matrix/Slitherine |
| Baldur's Gate 3 | Steam |
| Banished | Steam / GOG |
| Battlefield V | EA App / Origin |
| Beat Cop | Steam |
| Bodycam | Steam |
| Cold Waters | Steam |
| Combat Mission: Battle for Normandy | Battlefront.com |
| Combat Mission: Black Sea | Battlefront.com |
| Combat Mission: Cold War | Battlefront.com |
| Combat Mission: Final Blitzkrieg | Battlefront.com |
| Combat Mission: Fortress Italy | Battlefront.com |
| Combat Mission: Professional Edition | Battlefront.com |
| Combat Mission: Red Thunder | Battlefront.com |
| Combat Mission: Shock Force 2 | Battlefront.com |
| Crusader Kings III | Steam / Paradox |
| Cyberpunk 2077 | Steam / GOG |
| DEFCON | Steam |
| Democracy 3 | Steam / GOG |
| Disco Elysium | Steam / GOG |
| Destroyer: The U-Boat Hunter | Steam |
| Door Kickers 2 | Steam |
| Dorfromantik | Steam |
| Fallout 4 | Steam |
| FTL: Faster Than Light | Steam / GOG |
| Frostpunk | Steam |
| Frostpunk 2 | Steam |
| Full Spectrum Warrior | Steam |
| Grand Theft Auto V Enhanced | Steam / Rockstar |
| Gunner, HEAT, PC! | Steam |
| Hearts of Iron IV | Steam / Paradox |
| Hogwarts Legacy | Steam |
| Jazzpunk: Director's Cut | Steam |
| Last Train Home | Steam |
| Potion Craft: Alchemist Simulator | Steam |
| Rebel Cops | Steam |
| Regiments | Steam |
| RIOT - Civil Unrest | Steam |
| S.T.A.L.K.E.R. 2: Heart of Chornobyl | Steam |
| Shadows of Doubt | Steam |
| Sherman Commander | Steam |
| Sid Meier's Pirates! | Steam |
| Sid Meier's Railroads! | Steam |
| SimCity | EA App / Origin |
| Squad | Steam |
| SteamVR | Steam |
| Suzerain | Steam |
| Tabletop Simulator | Steam |
| The Elder Scrolls V: Skyrim | Steam |
| The Jackbox Megapicker | Steam |
| The Jackbox Party Pack 7 | Steam |
| The Troop | Steam |
| The Wolf Among Us | Steam |
| This Is the Police | Steam |
| Untitled Goose Game | Steam / GOG |
| War Hospital | Steam |
| Warhammer 40,000: Space Marine 2 | Steam |
| WARNO | Steam |
| We. The Revolution | Steam |
| Wingspan Soundtrack | Steam |
| Yes, Your Grace | Steam |

### Specialized / Simulation Software

| Software | Source |
|---|---|
| Steel Beasts Pro PE | esimgames.com |
| Steel Beasts Map Transfer Tools | esimgames.com |
| Steel Beasts Maps | esimgames.com |

### NVIDIA Drivers & Tools

| Software | Source |
|---|---|
| NVIDIA Control Panel | NVIDIA driver installer |
| NVIDIA CUDA 11.3 (Development, Documentation, Runtime, Samples, Visual Studio Integration) | NVIDIA CUDA Toolkit |
| NVIDIA FrameView SDK | NVIDIA |
| NVIDIA GeForce Experience | NVIDIA |
| NVIDIA Graphics Driver 591.86 | NVIDIA |
| NVIDIA Nsight Compute 2021.1.0 | NVIDIA |
| NVIDIA Nsight Systems 2021.1.3 | NVIDIA |
| NVIDIA Nsight Visual Studio Edition 2021.1.0 | NVIDIA |
| NVIDIA Tools Extension SDK (NVTX) | NVIDIA |

### Platform Runtimes & SDK Components

These are typically installed as dependencies by other software and cannot be independently managed via a package manager.

| Software | Source |
|---|---|
| Epic Online Services | Epic Games |
| IIS 10.0 Express | Microsoft (Web Platform Installer) |
| LG Monitor App Installer | LG |
| Microsoft .NET SDK 9.0/10.0 from Visual Studio | Visual Studio Installer |
| Microsoft Azure Authoring Tools v2.9.7 | Azure SDK |
| Microsoft Azure Compute Emulator v2.9.7 | Azure SDK |
| Microsoft Azure Libraries for .NET v2.9 | Azure SDK |
| Microsoft SQL Server 2016 LocalDB | Microsoft |
| Microsoft SQL Server 2019 LocalDB | Microsoft |
| OpenAL | openal.org |
| Realtek High Definition Audio Driver | OEM / Realtek |
| Rockstar Games SDK | Rockstar Games |
| Windows SDK 10.0.19041 | Microsoft |
| Windows SDK AddOn | Microsoft |
| Windows Subsystem for Linux WSLg Preview | Microsoft |
| devolo Cockpit | devolo.com |

### Windows Built-in & Microsoft Store Apps

These are Windows system components or Microsoft Store apps pre-installed or managed by Windows Update — no manual installation required.

- AV1 Video Extension
- AVC Encoder Video Extension
- CertsUpdater
- Copilot
- Cross Device Experience Host
- English (United Kingdom) Local Experience Pack
- Films & TV
- Game Bar
- Game Speech Window
- Get Help
- HEIF Image Extension
- Intel Graphics Command Center
- Microsoft .Net Native Framework/Runtime packages
- Microsoft Bing
- Microsoft Clipchamp
- Microsoft Edge Game Assist
- Microsoft Engagement Framework
- Microsoft Office Desktop Apps
- Microsoft People
- Microsoft Photos
- Microsoft Sticky Notes
- Microsoft Teams Meeting Add-in
- Microsoft To Do
- Microsoft Update Health Tools
- Mixed Reality Portal
- MPEG-2 Video Extension
- News
- OneNote for Windows 10
- Outlook for Windows
- Paint
- Phone Link
- Power Automate
- Print 3D
- Quick Assist
- Raw Image Extension
- Snipping Tool
- Solitaire & Casual Games
- Start Experiences App
- Store Experience Host
- VP9 Video Extensions
- Web Media Extensions
- WebP Image Extension
- WhatsApp
- Widgets Platform Runtime
- Windows Advanced Settings
- Windows Application Compatibility Enhancements
- Windows Calculator
- Windows Camera
- Windows Clock
- Windows Maps
- Windows Notepad
- Windows Package Manager Source (winget) V2
- Windows Security
- Windows Web Experience Pack
- WindowsAppRuntime (1.2–1.8)
- WinAppRuntime
- Xbox
- Xbox Console Companion
- Xbox Game Bar Plugin
- Xbox Identity Provider
- Xbox TCUI

