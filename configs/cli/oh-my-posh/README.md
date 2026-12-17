# Oh My Posh Module

- **Category**: Command-Line Tool (`cli`)
- **Status**: `ready-slot`
- **Upstream**: [jandedobbeleer/oh-my-posh](https://github.com/jandedobbeleer/oh-my-posh)
- **Portable Target Path**: `%USERPROFILE%\.config\oh-my-posh`

## Prerequisites

- Oh My Posh installed (`winget install JanDeDobbeleer.OhMyPosh`).
- A patched Nerd Font configured in Windows Terminal.

## pywal16 Color Integration

Use terminal ANSI palette indices or `pywal16` theme variables in `.omp.json` or `.omp.yaml` to match prompt segments to your wallpaper.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules oh-my-posh -WhatIf
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules oh-my-posh
```

Add a sanitized `.omp.json` or `.omp.yaml` prompt config here.
