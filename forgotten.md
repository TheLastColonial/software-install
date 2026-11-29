# Forgotten Packages

Software seen on this PC or in older lists that is deliberately not in `winget-packages.config` or `choco-packages.config`.

## Skipped installed software

| Software | Winget ID | Reason |
|---|---|---|
| Java 8 | `Oracle.JavaRuntimeEnvironment` | Legacy runtime |
| Visual Studio Build Tools 2017 | `Microsoft.VisualStudio.2017.BuildTools` | Managed via Chocolatey (`visualstudio2017buildtools`) |
| NVIDIA Nsight Compute | `Nvidia.Nsight.Compute` | GPU tooling, install on demand |
| Windows PC Health Check | `Microsoft.WindowsPCHealthCheck` | Windows component |
| OpenAL | `CreativeTechnology.OpenAL` | Dependency of games |
| VC++ 2005-2013 redistributables, UI.Xaml 2.5/2.6, WindowsAppRuntime, .NET Native | various | Pulled in as dependencies |

## Removed from the lists (not installed on this PC, November 2026)

Discord, GIMP, Ruby, ProtonVPN, Python 3.10, Amazon Corretto 21, AWS SAM CLI, NoSQL Workbench, OneDrive, DocFX, CodeMeter Runtime, EA Desktop, Visual Studio 2022 Community.

## Chocolatey packages not managed

Claude Code CLI, Docker engine/CLI, OpenCode, unzip, KB patches (`KB2919355` etc.), `python`/`python3`, `dotnet-sdk`, and Visual Studio 2019 build tools are no longer installed here or are covered by winget equivalents.
