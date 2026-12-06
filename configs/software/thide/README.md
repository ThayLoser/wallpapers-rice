# THide Module

- **Category**: Desktop Software (`software`)
- **Status**: `ready-slot`
- **Upstream**: [amnweb/thide](https://github.com/amnweb/thide)
- **Portable Target Path**: `%USERPROFILE%\.config\thide` (or CLI invocation)

## Prerequisites

- THide installed on Windows 11 / Windows 10.
- Typically paired with [YASB](../yasb/README.md) to keep the native Windows taskbar hidden cleanly.

## pywal16 Color Integration

THide focuses purely on lightweight taskbar visibility toggling via system tray or CLI flags, keeping the desktop uncluttered for YASB and Komorebi.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules thide -WhatIf
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules thide
```

Drop startup arguments, scheduled-task notes, or config files into this directory.
