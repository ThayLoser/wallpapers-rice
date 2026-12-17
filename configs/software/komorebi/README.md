# Komorebi Module

- **Category**: Desktop Software (`software`)
- **Status**: `ready-slot` (Komorebi + whkd contributions welcome)
- **Upstream**: [LGUG2Z/komorebi](https://github.com/LGUG2Z/komorebi)
- **Portable Target Path**: `%USERPROFILE%\.config\komorebi`

This module has the setup notes, but no config files yet. Tested Komorebi + whkd configs are welcome, especially ones that work with the included [YASB controls and workspace widgets](../yasb/README.md).

## Contributions Welcome

If you send a config, include:

- Sanitized `komorebi.json` and any application rules it references, such as `applications.json`.
- A companion `whkdrc` with a short keybinding reference.
- Installation and backup instructions with the actual config paths, any path overrides, and the Komorebi, whkd, and YASB versions tested on Windows 11.
- Verification of startup, workspace switching, and the existing YASB Komorebi controls. If palette integration is included, document and test border colors after a wallpaper change.

The target path above is a repo convention. Tell people where your setup loads Komorebi configs and `whkdrc`; they may live in different places. The usual `whkdrc` path is `%USERPROFILE%\.config\whkdrc`.

See [CONTRIBUTING.md](../../../CONTRIBUTING.md) for the contribution workflow and repository checks.

## Prerequisites

- Komorebi installed via `winget install LGUG2Z.komorebi` or `scoop install komorebi`.
- whkd installed and configured for the companion keybindings.
- `pywal16` generating `%USERPROFILE%\.cache\wal`.

## pywal16 Color Integration

A contribution can bind window border colors inside `komorebi.json` or through a `pywal16` template in `%USERPROFILE%\.config\wal\templates\`. Include the template and reload instructions needed to follow the active wallpaper palette; no Komorebi palette integration is shipped yet.

## Backup & Drop-In Usage

```powershell
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules komorebi -WhatIf
pwsh -NoProfile -File ..\..\..\scripts\Backup-Configs.ps1 -Modules komorebi
```

The backup helper covers `%USERPROFILE%\.config\komorebi` only. Back up `whkdrc` and any Komorebi configs stored elsewhere separately before testing contributed files.
