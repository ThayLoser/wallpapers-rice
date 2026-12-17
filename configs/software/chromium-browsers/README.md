# Chromium Browsers Module

- **Category**: Desktop Software (`software`)
- **Status**: `ready-slot`
- **Upstream**: [Helium Browser](https://github.com/imputnet/helium) (supports Chrome, Edge, Brave, Vivaldi, Opera)
- **Portable Target Path**: Browser profile / theme extension settings

## Prerequisites

- Any Chromium-based browser on Windows 11.
- `pywal16` generating `%USERPROFILE%\.cache\wal\colors.json`.

## pywal16 Color Integration

Use a Chromium theme generator or start-page extension that reads `%USERPROFILE%\.cache\wal` to carry your wallpaper colors into browser tabs and new-tab pages.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules chromium-browsers -WhatIf
```

Add custom Chromium theme manifests or start-page CSS presets here.
