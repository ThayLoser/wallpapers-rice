# Fastfetch Module

- **Category**: Command-Line Tool (`cli`)
- **Status**: `ready-slot`
- **Upstream**: [fastfetch-cli/fastfetch](https://github.com/fastfetch-cli/fastfetch)
- **Portable Target Path**: `%USERPROFILE%\.config\fastfetch`

## Prerequisites

- Fastfetch installed (`winget install Fastfetch-cli.Fastfetch`).
- Nerd Font configured in your terminal for glyph rendering.

## pywal16 Color Integration

Set `config.jsonc` display colors with ANSI tokens (`blue`, `cyan`, `magenta`, and others) or `pywal16` hex templates. The colors can then follow each `wal -i` run.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules fastfetch -WhatIf
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules fastfetch
```

Add a sanitized `config.jsonc` and any optimized ASCII or image logos here. Remove personal paths first.
