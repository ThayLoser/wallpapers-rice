# Spicetify Module

- **Category**: Desktop Software (`software`)
- **Status**: `wip` *(Work in Progress)*
- **Upstream**: [spicetify/cli](https://github.com/spicetify/cli)
- **Portable Target Path**: `%APPDATA%\spicetify`

## Prerequisites

- Official Spotify desktop client + `spicetify` CLI installed on Windows 11.
- `pywal16` generating `%USERPROFILE%\.cache\wal`.

## pywal16 Color Integration

This module is currently **Work in Progress**. Planned integration generates a `color.ini` theme from `pywal16` templates and triggers `spicetify apply` safely after wallpaper changes.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules spicetify -WhatIf
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules spicetify
```

Contributions for stable Windows 11 Spicetify + `pywal16` integration are tracked on [What to contribute](https://github.com/ThayLoser/wallpapers-rice/wiki/What-to-contribute).
