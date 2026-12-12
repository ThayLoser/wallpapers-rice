<div align="center">

# Wallpaper Rice

**A lightweight, wallpaper-driven desktop setup for Windows 11 powered by `pywal16`.**

<p>
  <a href="./LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/License-MIT-blue.svg" /></a>
  <img alt="Platform: Windows 11" src="https://img.shields.io/badge/Platform-Windows%2011-0078D4?logo=windows11&logoColor=white" />
  <a href="https://github.com/eylles/pywal16"><img alt="Powered by pywal16" src="https://img.shields.io/badge/Colors-pywal16-6951B3" /></a>
</p>

<h3>
  <a href="#what-it-means">Overview</a>
  <span> &middot; </span>
  <a href="#quick-start">Quick Start</a>
  <span> &middot; </span>
  <a href="#software-included">Software</a>
  <span> &middot; </span>
  <a href="#command-line-tools-included">CLI Tools</a>
  <span> &middot; </span>
  <a href="https://github.com/ThayLoser/wallpapers-rice/wiki">Wiki</a>
  <span> &middot; </span>
  <a href="https://github.com/ThayLoser/wallpapers-rice/discussions">Discussions</a>
</h3>

</div>

> [!IMPORTANT]
> **This repository is actively under development.**
>
> **Last update:** 2026-12-12
>
> **Feature checklist:**
>
> - [ ] Logo and desktop showcase screenshots (`assets/`)
> - [x] Explanation of a wallpaper-driven setup
> - [x] Synchronized list of supported software and CLI tools
> - [x] Modular per-tool configuration layout (`configs/`)
> - [x] Core setup, backup, and quality-check scripts (`scripts/`)
> - [ ] Additional application dotfiles (`configs/*/`; YASB available, Komorebi + whkd contributions welcome)
> - [ ] Curated wallpaper collection (`wallpapers/`)
> - [x] Sample portable color palette (`color_palettes/`)
> - [x] Community governance, templates, and CI quality gates
> - [x] AI policy and credits
> - [x] Synchronized GitHub Wiki

---

## Preview

Desktop showcase screenshots (`banner.png`, `preview-dark.png`, and `preview-light.png`) are tracked via drop-in slots in [`assets/`](./assets/README.md). Real screenshots will appear here once captured on Windows 11.

## What It Means

- A wallpaper-driven setup **adapts to your wallpaper**: taskbar, tiling manager, shell, editor, and terminal colors follow the dominant tones of your background image.
- **Dynamic wallpaper support**: changing your wallpaper updates generated palette files for connected themes. YASB includes color integration; Komorebi + whkd configs and palette integration are open for contribution.
- **Minimal, clean, and cohesive**: every module is independent so you can adopt the full rice or pick only the tools you use.
- **Speed and performance first**: lightweight configs and on-demand scripts with zero heavy background polling daemons.

> [!NOTE]
> Tested primarily on **Windows 11** with **PowerShell 7+**. Windows 10 is best-effort; some native styling features and icon fonts (`Segoe Fluent Icons`) require manual adjustments on Windows 10.

## What This Repository Contains

- **Modular tool slots** ([`configs/`](./configs/README.md)) for 10 desktop applications and 4 CLI utilities with portable target paths.
- **Core PowerShell utilities** ([`scripts/`](./scripts/)) for prerequisite checking, timestamped configuration backups, safe `pywal16` palette generation, and repository validation.
- **Sample color palette & drop-in folders** ([`color_palettes/`](./color_palettes/README.md), [`wallpapers/`](./wallpapers/README.md), and [`assets/`](./assets/README.md)).
- **Synchronized Wiki guides** in the [Wallpaper Rice Wiki](https://github.com/ThayLoser/wallpapers-rice/wiki).

## Quick Start

### Prerequisites

- **OS**: Windows 11 (recommended)
- **Shell**: [PowerShell 7+](https://github.com/PowerShell/PowerShell) (`pwsh`)
- **Palette engine**: [Python 3.5+](https://www.python.org/downloads/), [ImageMagick](https://imagemagick.org), and [pywal16](https://github.com/eylles/pywal16)
- **Fonts**: `Segoe Fluent Icons` (built into Windows 11) and a patched [Nerd Font](https://www.nerdfonts.com/) (e.g., `JetBrainsMono Nerd Font`)

### Run Core Utilities

```powershell
# 1. Verify required tools on your system (read-only)
pwsh -NoProfile -File .\scripts\Check-Prerequisites.ps1 -IncludeOptional

# 2. Back up your existing user configurations before changing anything
pwsh -NoProfile -File .\scripts\Backup-Configs.ps1 -All -WhatIf
pwsh -NoProfile -File .\scripts\Backup-Configs.ps1 -All

# 3. Generate a pywal16 color palette from a wallpaper (dry-run first)
pwsh -NoProfile -File .\scripts\Apply-Wallpaper.ps1 -WallpaperPath "C:\path\to\wallpaper.jpg" -WhatIf
```

For full step-by-step instructions, read [Getting Started](https://github.com/ThayLoser/wallpapers-rice/wiki/Getting-Started) and [Customization](https://github.com/ThayLoser/wallpapers-rice/wiki/Customization) on the Wiki.

## Software Included

Each application has a self-contained module slot under [`configs/software/`](./configs/README.md#desktop-software):

- [YASB](https://github.com/amnweb/yasb) ([module](./configs/software/yasb/README.md)) — Highly configurable Windows status bar written in Python and QML.
- [Komorebi](https://github.com/LGUG2Z/komorebi) ([module](./configs/software/komorebi/README.md)) — Tiling window manager for Windows. Tested Komorebi + whkd configs are welcome; this module currently contains documentation only.
- [Nilesoft Shell](https://github.com/moudey/Shell) ([module](./configs/software/nilesoft-shell/README.md)) — Context menu manager for Windows File Explorer.
- [PowerShell 7+](https://github.com/PowerShell/PowerShell) ([module](./configs/software/powershell/README.md)) — Cross-platform modern PowerShell shell and profile.
- Chromium-based browsers — Chrome, Edge, Brave, Vivaldi, Opera, [Helium Browser](https://github.com/imputnet/helium) ([module](./configs/software/chromium-browsers/README.md)).
- Firefox-based browsers — Firefox, Waterfox, Pale Moon, [Zen Browser](https://github.com/zen-browser/desktop) ([module](./configs/software/firefox-browsers/README.md)).
- [Spicetify](https://github.com/spicetify/cli) ([module](./configs/software/spicetify/README.md)) — Command-line tool to customize the Spotify client **(Work in Progress)**.
- [Windhawk](https://github.com/ramensoftware/windhawk) ([module](./configs/software/windhawk/README.md)) — Customization marketplace for Windows programs.
- [Visual Studio Code](https://github.com/microsoft/vscode) ([module](./configs/software/vscode/README.md)) — Extensible code editor.
- [THide](https://github.com/amnweb/thide) ([module](./configs/software/thide/README.md)) — Lightweight Windows 10/11 utility to hide/show the taskbar via tray or CLI.

## Command-Line Tools Included

Each CLI utility has a self-contained module slot under [`configs/cli/`](./configs/README.md#command-line-tools):

- [Oh My Posh](https://github.com/jandedobbeleer/oh-my-posh) ([module](./configs/cli/oh-my-posh/README.md)) — Customizable, low-latency prompt theme engine.
- [Fastfetch](https://github.com/fastfetch-cli/fastfetch) ([module](./configs/cli/fastfetch/README.md)) — Fast, feature-rich system information tool.
- [Cava](https://github.com/karlstav/cava) ([module](./configs/cli/cava/README.md)) — Cross-platform audio visualizer.
- [Yazi](https://github.com/sxyazi/yazi) ([module](./configs/cli/yazi/README.md)) — Blazing-fast terminal file manager written in Rust.

## Repository Structure

```text
wallpapers-rice/
├── .github/           # Issue forms, PR checklist, and CI quality workflows
├── assets/            # Showcase screenshots and banner drop-in slots
├── color_palettes/    # Sample pywal16 JSON palettes and schema notes
├── configs/           # 14 modular software & CLI slots (pick-and-choose)
├── scripts/           # Core PowerShell 7+ utilities & repo quality validator
├── wallpapers/        # Curated wallpaper drop-in directory & attribution log
├── CHANGELOG.md       # Release history (Keep a Changelog)
├── CODE_OF_CONDUCT.md # Contributor Covenant v2.1
├── CONTRIBUTING.md    # Contribution workflow and verification steps
└── LICENSE            # MIT License
```

## Contributing

Contributions are welcome. Please read [CONTRIBUTING.md](./CONTRIBUTING.md), follow the [Code of Conduct](./CODE_OF_CONDUCT.md), and check [What to contribute](https://github.com/ThayLoser/wallpapers-rice/wiki/What-to-contribute) on the Wiki. For questions or sharing your setup, use [GitHub Discussions](https://github.com/ThayLoser/wallpapers-rice/discussions).

Contributions of tested **Komorebi + whkd configs** would be appreciated. If you use them with YASB on Windows 11, share sanitized configs, keybindings, and setup instructions in the [Komorebi module](./configs/software/komorebi/README.md#contributions-welcome).

## AI Policy

I have nothing against the usage of LLMs in the project—in fact, I use them myself. I believe AI can speed up development in meaningful ways and help with learning new concepts.

However, using AI cannot act as an excuse for failing to understand, review, and test the changes proposed. Furthermore, I expect communication with a real person, not a computer. This includes PR/issue text, comments in discussions, and review replies. A short summary of minor changes may be AI-assisted without explicit disclosure, but the reasoning and motivation behind every change must come from the contributor and reflect their own understanding.

AI-generated images, artwork, banners, screenshots, and wallpapers—as well as color palettes derived from them—are strictly not allowed anywhere in this repository (`wallpapers/`, `assets/`, `configs/`, `color_palettes/`). All visual media must be verified human-made artwork, authentic photography, or real desktop screenshots with clear provenance and attribution.

Pull requests that fail to adhere to these requirements may be rejected without further notice.

## Credits

- [MrDLingters](https://github.com/MrDLingters) — Motivated me to start this project.
- [r/unixporn](https://www.reddit.com/r/unixporn/) — Inspiration for desktop customization and cohesion.
- [pywal16](https://github.com/eylles/pywal16) — 16-color palette generator powering the wallpaper-driven workflow.
- [YASB](https://github.com/amnweb/yasb) — Inspiration for Windows desktop polish and repository documentation standards.

## License

Copyright (c) 2026 ThayLoser. Released under the [MIT License](./LICENSE).
