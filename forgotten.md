# Forgotten Packages

Software seen on this PC or in older lists that is deliberately not in `winget-packages.config`.

## Skipped installed software

| Software | Winget ID | Reason |
|---|---|---|
| OpenAL | `CreativeTechnology.OpenAL` | Dependency of games |
| VC++ 2005-2013 redistributables, UI.Xaml 2.5/2.6, WindowsAppRuntime, .NET Native | various | Pulled in as dependencies. VC++ 2005-2013 kept for Combat Mission |
| CertsUpdater (Saber Interactive) | none | Desktop helper installed by a game, not managed by any package manager. Leave it alone unless the game is removed |

## Retired

Chocolatey is no longer used and has been removed from this PC. Its packages (`dotnetfx`, Visual Studio 2017 Build Tools and its VC tools workload, the `git`/`fzf`/`vcredist140` duplicates, and the Windows KB patches) were removed. The KB patches were only Chocolatey records; none of them were installed in Windows.
