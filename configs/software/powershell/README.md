# PowerShell 7+ Module

- **Category**: Desktop Software (`software`)
- **Status**: `ready-slot`
- **Upstream**: [PowerShell/PowerShell](https://github.com/PowerShell/PowerShell)
- **Portable Target Path**: `$PROFILE` (`%USERPROFILE%\Documents\PowerShell`)

## Prerequisites

- PowerShell 7+ (`pwsh`) installed via `winget install Microsoft.PowerShell`.
- `pywal16` installed for ANSI sequence generation.

## pywal16 Color Integration

Your PowerShell profile can load Oh My Posh, start Fastfetch, and apply cached `pywal16` colors when a shell opens.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules powershell -WhatIf
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules powershell
```

Add sanitized `Microsoft.PowerShell_profile.ps1` snippets here. Use `$env:USERPROFILE` instead of a machine-specific path.
