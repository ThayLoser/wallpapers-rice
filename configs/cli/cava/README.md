# Cava Module

- **Category**: Command-Line Tool (`cli`)
- **Status**: `ready-slot`
- **Upstream**: [karlstav/cava](https://github.com/karlstav/cava)
- **Portable Target Path**: `%USERPROFILE%\.config\cava`

## Prerequisites

- Cava installed on Windows 11 (`scoop install cava` or official release binary).

## pywal16 Color Integration

Bind gradient color keys inside Cava's `config` file via a `pywal16` template so visualizer bars mirror the dominant palette extracted from your wallpaper.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules cava -WhatIf
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules cava
```

Drop your sanitized Cava `config` file here for portable sharing.
