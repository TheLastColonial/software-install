# Forgotten Packages

Packages referenced in `README.md` that are not present in `winget-all-packages.config`.

## Explicit Winget ID in README — Not in Config

| Software | Winget ID | README Section |
|---|---|---|
| Visual Studio Community (legacy) | `Microsoft.VisualStudio.Community` | Both (Chocolatey & Winget) |

## Chocolatey-Only — No Winget Equivalent Added

These appear in the README as Chocolatey-only. A winget package may exist but the ID was not confirmed, so they were not added to the config.

| Software | Chocolatey ID | Notes |
|---|---|---|
| Claude Code CLI | `claude-code` | Winget ID unconfirmed |
| Docker CLI | `docker-cli` | Covered by Docker Desktop in config |
| Docker Engine | `docker` | Covered by Docker Desktop in config |
| .NET Framework | `dotnetfx` | Possible: `Microsoft.DotNet.Framework.4.8` |
| .NET SDK (current) | `dotnet-sdk` | Covered by version-specific SDK entries in config |
| OpenCode | `opencode` | Winget ID unconfirmed |
| Python (generic) | `python`, `python3` | Covered by version-specific Python entries in config |
| unzip | `unzip` | Possible: `GnuWin32.UnZip` |
| Visual Studio 2017 workload (vctools) | `visualstudio2017-workload-vctools` | VS workload component, not a standalone package |
| Visual Studio 2019 workload (vctools) | `visualstudio2019-workload-vctools` | VS workload component, not a standalone package |
| Visual Studio Installer | `visualstudio-installer` | Bundled with Visual Studio install |
| Windows KB Patches | `KB2919355`, `KB2919442`, `KB2999226`, `KB3033929`, `KB3035131` | Not available via winget |
