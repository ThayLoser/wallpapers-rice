# YASB Module

- **Category**: Desktop Software (`software`)
- **Status**: `ready-slot`
- **Upstream**: [amnweb/yasb](https://github.com/amnweb/yasb) ([Wiki](https://github.com/amnweb/yasb/wiki))
- **Portable Target Path**: `%USERPROFILE%\.config\yasb`

## Prerequisites

- Windows 11 (recommended) with `Segoe Fluent Icons` and a patched Nerd Font.
- `pywal16` installed and initialized (`wal -i <wallpaper>`).

## pywal16 Color Integration

YASB styles (`styles.css`) can import `pywal16`-generated CSS variables (`%USERPROFILE%\.cache\wal\colors.css`) so bar backgrounds, widget pills, and accent text update automatically whenever your wallpaper changes.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules yasb -WhatIf
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules yasb
```

Place exported `config.yaml` and `styles.css` files in this folder (with zero personal paths) before contributing or linking to `%USERPROFILE%\.config\yasb`.
