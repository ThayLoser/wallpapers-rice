# Modular Tool Configurations

Each application and CLI tool has its own module. Use the pieces you want and leave the rest alone.

YASB is the only module with config files right now. The [Komorebi + whkd module](./software/komorebi/README.md#contributions-welcome) is ready for tested configs, and so are the other modules marked **Ready Slot**.

## Before Applying Any Module

Back up your current settings before copying in a module. Preview the backup first, then run it:

```powershell
# Dry-run preview
pwsh -NoProfile -File ..\scripts\Backup-Configs.ps1 -All -WhatIf

# Create timestamped backup
pwsh -NoProfile -File ..\scripts\Backup-Configs.ps1 -All
```

## Desktop Software

| Tool | Module | Status | Portable Target Path |
|---|---|---|---|
| YASB | [yasb](./software/yasb/README.md) | Populated | `%USERPROFILE%\.config\yasb` |
| Komorebi + whkd | [komorebi](./software/komorebi/README.md) | Ready Slot (contributions welcome) | `%USERPROFILE%\.config\komorebi`; whkd: `%USERPROFILE%\.config\whkdrc` |
| Nilesoft Shell | [nilesoft-shell](./software/nilesoft-shell/README.md) | Ready Slot | `%ProgramFiles%\Nilesoft Shell\imports` |
| PowerShell 7+ | [powershell](./software/powershell/README.md) | Ready Slot | `$PROFILE` (`%USERPROFILE%\Documents\PowerShell`) |
| Chromium Browsers | [chromium-browsers](./software/chromium-browsers/README.md) | Ready Slot | Browser profile / theme extension settings |
| Firefox Browsers | [firefox-browsers](./software/firefox-browsers/README.md) | Ready Slot | `%APPDATA%\Mozilla\Firefox\Profiles\<profile>\chrome` |
| Spicetify | [spicetify](./software/spicetify/README.md) | **WIP** | `%APPDATA%\spicetify` |
| Windhawk | [windhawk](./software/windhawk/README.md) | Ready Slot | `%ProgramData%\Windhawk\ModsSource` |
| Visual Studio Code | [vscode](./software/vscode/README.md) | Ready Slot | `%APPDATA%\Code\User` |
| THide | [thide](./software/thide/README.md) | Ready Slot | `%USERPROFILE%\.config\thide` |

## Command-Line Tools

| Tool | Module | Status | Portable Target Path |
|---|---|---|---|
| Oh My Posh | [oh-my-posh](./cli/oh-my-posh/README.md) | Ready Slot | `%USERPROFILE%\.config\oh-my-posh` |
| Fastfetch | [fastfetch](./cli/fastfetch/README.md) | Ready Slot | `%USERPROFILE%\.config\fastfetch` |
| Cava | [cava](./cli/cava/README.md) | Ready Slot | `%USERPROFILE%\.config\cava` |
| Yazi | [yazi](./cli/yazi/README.md) | Ready Slot | `%APPDATA%\yazi\config` |
