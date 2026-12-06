# PowerShell 7+ Module

- **Category**: Desktop Software (`software`)
- **Status**: `ready-slot`
- **Upstream**: [PowerShell/PowerShell](https://github.com/PowerShell/PowerShell)
- **Portable Target Path**: `$PROFILE` (`%USERPROFILE%\Documents\PowerShell`)

## Prerequisites

- PowerShell 7+ (`pwsh`) installed via `winget install Microsoft.PowerShell`.
- `pywal16` installed for ANSI sequence generation.

## pywal16 Color Integration

Your PowerShell profile can initialize Oh My Posh, invoke Fastfetch, and apply cached `pywal16` terminal color sequences on startup with minimal latency.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules powershell -WhatIf
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules powershell
```

Place sanitized `Microsoft.PowerShell_profile.ps1` snippets here (using `$env:USERPROFILE` rather than hardcoded paths).
