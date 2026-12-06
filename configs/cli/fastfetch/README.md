# Fastfetch Module

- **Category**: Command-Line Tool (`cli`)
- **Status**: `ready-slot`
- **Upstream**: [fastfetch-cli/fastfetch](https://github.com/fastfetch-cli/fastfetch)
- **Portable Target Path**: `%USERPROFILE%\.config\fastfetch`

## Prerequisites

- Fastfetch installed (`winget install Fastfetch-cli.Fastfetch`).
- Nerd Font configured in your terminal for glyph rendering.

## pywal16 Color Integration

Configure `config.jsonc` display keys using standard ANSI color tokens (`blue`, `cyan`, `magenta`, etc.) or `pywal16` hex templates so Fastfetch output adapts with every `wal -i` run.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules fastfetch -WhatIf
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules fastfetch
```

Drop sanitized `config.jsonc` and custom ASCII/image logo assets (size-optimized, zero personal paths) here.
