# Packages Recommended for Removal

Packages in `winget-packages.config` that are end-of-life, superseded, or no longer relevant.

---

## End of Life — .NET

All three components (SDK, Desktop Runtime, ASP.NET Core) should be removed for each EOL release. Applications targeting these versions should be migrated to a supported release (.NET 8 LTS or .NET 10).

| Package | EOL Date |
|---|---|
| `Microsoft.DotNet.SDK.3_1` | December 13, 2022 |
| `Microsoft.DotNet.DesktopRuntime.3_1` | December 13, 2022 |
| `Microsoft.DotNet.AspNetCore.3_1` | December 13, 2022 |
| `Microsoft.DotNet.SDK.6` | November 12, 2024 |
| `Microsoft.DotNet.DesktopRuntime.6` | November 12, 2024 |
| `Microsoft.DotNet.AspNetCore.6` | November 12, 2024 |

**Replacement:** `Microsoft.DotNet.SDK.8` (LTS, supported until November 2026) or `Microsoft.DotNet.SDK.10` (already in config).

---

## End of Life — VC++ Redistributables

These are out of Microsoft support. The `Microsoft.VCRedist.2015+.x64/x86` packages (already in config) cover VC++ 2015 through 2022 and are the only redistributable actively maintained.

> **Caveat:** Some legacy software (games, old tools) may still require these as runtime dependencies even though they are out of support. Remove only if confident no installed software needs them.

| Package | EOL Date |
|---|---|
| `Microsoft.VCRedist.2005.x86` | April 14, 2015 |
| `Microsoft.VCRedist.2008.x64` | July 10, 2018 |
| `Microsoft.VCRedist.2008.x86` | July 10, 2018 |
| `Microsoft.VCRedist.2010.x64` | July 14, 2020 |
| `Microsoft.VCRedist.2010.x86` | July 14, 2020 |
| `Microsoft.VCRedist.2012.x64` | October 11, 2022 |
| `Microsoft.VCRedist.2012.x86` | October 11, 2022 |
| `Microsoft.VCRedist.2013.x64` | April 9, 2024 |
| `Microsoft.VCRedist.2013.x86` | April 9, 2024 |

---

## Superseded

| Package | Reason | Replacement in Config |
|---|---|---|
| `Microsoft.VisualStudio.2017.BuildTools` | Mainstream support ended April 10, 2022. VS 2022 Build Tools are current. | `Microsoft.VisualStudio.2022.Community` |
| `Microsoft.VisualStudio.2019.BuildTools` | Mainstream support ended April 9, 2024. Extended support until 2029 but VS 2022 is the current release. | `Microsoft.VisualStudio.2022.Community` |

---

## Licensing Concern

| Package | Reason | Replacement in Config |
|---|---|---|
| `Oracle.JavaRuntimeEnvironment` | Oracle changed the JRE licence in January 2023 — commercial use now requires a paid subscription. | `Amazon.Corretto.21.JDK` (already in config) |

---

## No Longer Relevant

| Package | Reason |
|---|---|
| `Microsoft.WindowsPCHealthCheck` | Windows 11 upgrade eligibility checker. Already running Windows 11 — no longer needed. |

---

## Summary

| Category | Count |
|---|---|
| EOL .NET | 6 |
| EOL VC++ Redistributables | 9 |
| Superseded Visual Studio | 2 |
| Licensing concern | 1 |
| No longer relevant | 1 |
| **Total** | **19** |
