# Visual Studio Code Module

- **Category**: Desktop Software (`software`)
- **Status**: `ready-slot`
- **Upstream**: [microsoft/vscode](https://github.com/microsoft/vscode)
- **Portable Target Path**: `%APPDATA%\Code\User`

## Prerequisites

- Visual Studio Code installed on Windows 11.
- `pywal16` generating `%USERPROFILE%\.cache\wal\colors.json`.

## pywal16 Color Integration

Pair VS Code with a `wal` theme extension or generated `workbench.colorCustomizations` in `settings.json` so editor chrome, tabs, and integrated terminal match your wallpaper automatically.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules vscode -WhatIf
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules vscode
```

Place sanitized `settings.json` or `pywal` theme overrides here before copying to `%APPDATA%\Code\User`.
