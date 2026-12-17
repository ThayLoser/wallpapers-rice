# Windhawk Module

- **Category**: Desktop Software (`software`)
- **Status**: `ready-slot`
- **Upstream**: [ramensoftware/windhawk](https://github.com/ramensoftware/windhawk)
- **Portable Target Path**: `%ProgramData%\Windhawk\ModsSource` (or Windhawk UI mod JSON exports)

## Prerequisites

- Windhawk installed on Windows 11 (`winget install RamenSoftware.Windhawk`).

## pywal16 Color Integration

Exported Windhawk mod settings JSON (such as Windows 11 taskbar/Start menu stylers) can reference or mirror accent tones produced by `pywal16`.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules windhawk -WhatIf
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules windhawk
```

Add exported mod JSON snippets and mod lists here. Remove machine-specific paths before sharing them.
