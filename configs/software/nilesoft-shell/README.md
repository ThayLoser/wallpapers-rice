# Nilesoft Shell Module

- **Category**: Desktop Software (`software`)
- **Status**: `ready-slot`
- **Upstream**: [moudey/Shell](https://github.com/moudey/Shell)
- **Portable Target Path**: `%ProgramFiles%\Nilesoft Shell\imports`

## Prerequisites

- Nilesoft Shell installed on Windows 11.
- Administrator rights if copying files directly into `%ProgramFiles%\Nilesoft Shell\imports`.

## pywal16 Color Integration

Map Nilesoft Shell theme colors (`theme.nss`) to `pywal16` background, foreground, and accent tokens via a `pywal16` template so File Explorer context menus adapt to the current wallpaper.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules nilesoft-shell -WhatIf
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules nilesoft-shell
```

Drop sanitized `.nss` configuration files here before copying them to `%ProgramFiles%\Nilesoft Shell\imports`.
