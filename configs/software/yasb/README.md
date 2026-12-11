# YASB Module

- **Category**: Desktop Software (`software`)
- **Status**: `populated`
- **Upstream**: [amnweb/yasb](https://github.com/amnweb/yasb) ([Wiki](https://github.com/amnweb/yasb/wiki))
- **Portable Target Path**: `%USERPROFILE%\.config\yasb`

## Preview

![YASB bar preview](./preview.png)

## Included Files

- `config.yaml` — Top status bar layout, widget definitions, Quick Launch providers, and wallpaper switcher settings (tested with the latest YASB release).
- `styles.css` — QSS/CSS styling for the bar and popups using `pywal16` variables alongside Catppuccin-style accent fallbacks.
- `preview.png` — Cropped screenshot of the active bar layout.

## Prerequisites

- **OS**: Windows 11 (recommended) with the latest [YASB](https://github.com/amnweb/yasb) release installed.
- **Icons**: `Segoe Fluent Icons` (built into Windows 11).
- **Font**: **JetBrainsMono Nerd Font (`JetBrainsMono NFP`)** from [Nerd Fonts](https://www.nerdfonts.com/font-downloads) — required because `styles.css` sets `"JetBrainsMono NFP"` and `config.yaml` uses Nerd Font glyphs (base typeface: [JetBrains Mono](https://www.jetbrains.com/lp/mono/)).
- **Palette Engine**: `pywal16` installed and initialized (`wal -i <wallpaper>`).
- **Optional**: [Komorebi](https://github.com/LGUG2Z/komorebi) + `whkd` for the `komorebi_control` and `komorebi_workspaces` widgets. Companion configs are not included; [tested contributions are welcome](../komorebi/README.md#contributions-welcome).

## pywal16 Color Integration

`styles.css` imports `%USERPROFILE%\.cache\wal\colors.css` (`@import url('../../.cache/wal/colors.css');`), which `pywal16` generates automatically on every `wal -i` run. No custom `pywal16` template is required for YASB.

## Post-Copy Adjustments

After copying `config.yaml` and `styles.css` to `%USERPROFILE%\.config\yasb`, review these settings:

- **Wallpaper folder**: Replace `C:\Users\<username>\Pictures\Wallpapers` under `widgets.wallpapers.options.image_path` in `config.yaml` with your local wallpaper directory.
- **Browser bookmarks**: `widgets.quick_launch.options.providers.bookmarks.browser` defaults to `brave` (`Default` profile). Switch this to your preferred browser (`chrome`, `edge`, `firefox`, `vivaldi`, etc.) if needed.
- **Omitted / commented items**: The `weather` widget, Quick Launch `github_notifications` provider, and the optional `yasb.ps1` `run_after` hook are omitted or commented out until their companion setup is ready.

## Backup & Apply

Back up any existing YASB configuration first, then copy the files into `%USERPROFILE%\.config\yasb`:

```powershell
# 1. Back up existing YASB config (dry-run, then execute)
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules yasb -WhatIf
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules yasb

# 2. Copy config files to the YASB config directory
New-Item -ItemType Directory -Path "$env:USERPROFILE\.config\yasb" -Force | Out-Null
Copy-Item -Path .\config.yaml, .\styles.css -Destination "$env:USERPROFILE\.config\yasb" -Force
```
