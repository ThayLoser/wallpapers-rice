# Firefox Browsers Module

- **Category**: Desktop Software (`software`)
- **Status**: `ready-slot`
- **Upstream**: [Zen Browser](https://github.com/zen-browser/desktop) (supports Firefox, Waterfox, Pale Moon)
- **Portable Target Path**: `%APPDATA%\Mozilla\Firefox\Profiles\<profile>\chrome`

## Prerequisites

- Firefox-based browser (such as Zen Browser or Mozilla Firefox) with `toolkit.legacyUserProfileCustomizations.stylesheets` enabled in `about:config`.
- `pywal16` generating `%USERPROFILE%\.cache\wal\colors.css`.

## pywal16 Color Integration

Import `pywal16` CSS variables inside `userChrome.css` and `userContent.css` (or pair with a `pywalfox` bridge) to theme tabs, sidebars, and internal pages dynamically.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules firefox-browsers -WhatIf
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules firefox-browsers
```

Add `userChrome.css` and `userContent.css` presets here so they’re ready to copy into a browser profile.
