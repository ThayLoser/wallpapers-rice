# Yazi Module

- **Category**: Command-Line Tool (`cli`)
- **Status**: `ready-slot`
- **Upstream**: [sxyazi/yazi](https://github.com/sxyazi/yazi)
- **Portable Target Path**: `%APPDATA%\yazi\config`

## Prerequisites

- Yazi installed on Windows 11 (`winget install sxyazi.yazi` or `scoop install yazi`).
- Nerd Font enabled in Windows Terminal for file-type icons.

## pywal16 Color Integration

Generate or link `theme.toml` using `pywal16` colors so selection highlights, status bars, and directory panes stay consistent with your desktop theme.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules yazi -WhatIf
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules yazi
```

Place sanitized `yazi.toml`, `keymap.toml`, and `theme.toml` files in this folder.
