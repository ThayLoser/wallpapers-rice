# Nilesoft Shell Module

- **Category**: Desktop Software (`software`)
- **Status**: `ready-slot`
- **Upstream**: [moudey/Shell](https://github.com/moudey/Shell)
- **Portable Target Path**: `%ProgramFiles%\Nilesoft Shell\imports`

## Prerequisites

- Nilesoft Shell installed on Windows 11.
- Administrator rights if copying files directly into `%ProgramFiles%\Nilesoft Shell\imports`.

## pywal16 Color Integration

Use a `pywal16` template to map the background, foreground, and accent colors in `theme.nss` to your wallpaper palette.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules nilesoft-shell -WhatIf
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules nilesoft-shell
```

Add sanitized `.nss` files here, then copy them to `%ProgramFiles%\Nilesoft Shell\imports`.
