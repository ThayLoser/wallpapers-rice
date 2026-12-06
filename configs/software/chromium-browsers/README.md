# Chromium Browsers Module

- **Category**: Desktop Software (`software`)
- **Status**: `ready-slot`
- **Upstream**: [Helium Browser](https://github.com/imputnet/helium) (supports Chrome, Edge, Brave, Vivaldi, Opera)
- **Portable Target Path**: Browser profile / theme extension settings

## Prerequisites

- Any Chromium-based browser on Windows 11.
- `pywal16` generating `%USERPROFILE%\.cache\wal\colors.json`.

## pywal16 Color Integration

Use a `pywal16`-compatible Chromium theme generator or custom startpage/CSS extension reading `%USERPROFILE%\.cache\wal` outputs so browser tabs and new-tab pages follow your wallpaper tones.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules chromium-browsers -WhatIf
```

Drop custom Chromium theme manifests or startpage CSS presets into this directory.
