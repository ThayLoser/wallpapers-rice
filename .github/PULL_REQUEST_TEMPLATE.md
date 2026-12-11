## Summary & Motivation

<!-- Describe what this PR changes and WHY in your own words. -->

## Affected Areas

- [ ] Main documentation (`README.md`, `CONTRIBUTING.md`, etc.)
- [ ] Tool configuration module (`configs/software/` or `configs/cli/`)
- [ ] Core scripts (`scripts/*.ps1`)
- [ ] Wallpapers / color palettes (`wallpapers/`, `color_palettes/`)
- [ ] CI / repository config (`.github/`)
- [ ] Companion Wiki (`wallpapers-rice.wiki`) — note corresponding Wiki update if applicable

## Verification Checklist

- [ ] Tested locally on **Windows 11** (including live `wal -i <image>` or `scripts/Apply-Wallpaper.ps1` where applicable).
- [ ] Verified no hardcoded personal usernames, drive letters, or secrets remain.
- [ ] Ran `pwsh -NoProfile -File .\scripts\Test-RepoQuality.ps1 -RepoPath .` with exit code `0`.
- [ ] Added or updated screenshots in the PR description (if visual UI or showcase files changed).

## AI Policy Attestation *(Required)*

- [ ] I have read and followed the repository's [AI Policy](../README.md#ai-policy): I personally reviewed, understood, and tested every change in this PR, and the reasoning above reflects my own understanding.
- [ ] No AI-generated images, artwork, banners, screenshots, or wallpapers (nor color palettes derived from them) are included in this PR.
