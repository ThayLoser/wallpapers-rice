# Komorebi Module

- **Category**: Desktop Software (`software`)
- **Status**: `ready-slot`
- **Upstream**: [LGUG2Z/komorebi](https://github.com/LGUG2Z/komorebi)
- **Portable Target Path**: `%USERPROFILE%\.config\komorebi`

## Prerequisites

- Komorebi installed via `winget install LGUG2Z.komorebi` or `scoop install komorebi`.
- `pywal16` generating `%USERPROFILE%\.cache\wal`.

## pywal16 Color Integration

Bind active/inactive border colors inside `komorebi.json` (or via a `pywal16` template in `%USERPROFILE%\.config\wal\templates\`) to match your active wallpaper palette.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules komorebi -WhatIf
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules komorebi
```

Drop sanitized `komorebi.json` and `applications.json` files here for sharing or restoring to `%USERPROFILE%\.config\komorebi`.
