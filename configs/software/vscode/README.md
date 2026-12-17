# Visual Studio Code Module

- **Category**: Desktop Software (`software`)
- **Status**: `ready-slot`
- **Upstream**: [microsoft/vscode](https://github.com/microsoft/vscode)
- **Portable Target Path**: `%APPDATA%\Code\User`

## Prerequisites

- Visual Studio Code installed on Windows 11.
- `pywal16` generating `%USERPROFILE%\.cache\wal\colors.json`.

## pywal16 Color Integration

Use a `wal` theme extension or `workbench.colorCustomizations` in `settings.json` to bring your wallpaper colors into the editor, tabs, and integrated terminal.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules vscode -WhatIf
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules vscode
```

Add a sanitized `settings.json` or `pywal` theme override here, then copy it to `%APPDATA%\Code\User`.
