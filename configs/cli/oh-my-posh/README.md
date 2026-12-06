# Oh My Posh Module

- **Category**: Command-Line Tool (`cli`)
- **Status**: `ready-slot`
- **Upstream**: [jandedobbeleer/oh-my-posh](https://github.com/jandedobbeleer/oh-my-posh)
- **Portable Target Path**: `%USERPROFILE%\.config\oh-my-posh`

## Prerequisites

- Oh My Posh installed (`winget install JanDeDobbeleer.OhMyPosh`).
- A patched Nerd Font configured in Windows Terminal.

## pywal16 Color Integration

Use terminal ANSI palette indices or `pywal16`-generated theme variables in your `.omp.json` / `.omp.yaml` prompt theme so segments automatically match your active wallpaper.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules oh-my-posh -WhatIf
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules oh-my-posh
```

Place sanitized `.omp.json` or `.omp.yaml` prompt configs inside this directory.
