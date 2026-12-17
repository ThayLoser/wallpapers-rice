# Cava Module

- **Category**: Command-Line Tool (`cli`)
- **Status**: `ready-slot`
- **Upstream**: [karlstav/cava](https://github.com/karlstav/cava)
- **Portable Target Path**: `%USERPROFILE%\.config\cava`

## Prerequisites

- Cava installed on Windows 11 (`scoop install cava` or official release binary).

## pywal16 Color Integration

Use a `pywal16` template to set Cava’s gradient colors from your wallpaper palette.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules cava -WhatIf
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules cava
```

Add a sanitized Cava `config` file here so others can use your setup.
