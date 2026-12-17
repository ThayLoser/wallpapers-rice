# Changelog

All notable changes to **Wallpaper Rice** will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Golden Ridge wallpaper (`landscape-golden-ridge.jpg`) and its portable `pywal16` dark palette, added on 2026-12-13.
- Tarisland wallpaper (`fantasy-tarisland.jpg`) and its portable `pywal16` dark palette, added on 2026-12-12.
- Read-only `Show-Palette.ps1` preview for saved palettes, including 16-color swatches and foreground/background contrast.
- Modular configuration layout under `configs/software/` (10 tools) and `configs/cli/` (4 tools) with portable target paths and drop-in guides.
- Core PowerShell 7+ utilities in `scripts/`: `Check-Prerequisites.ps1`, `Backup-Configs.ps1`, `Apply-Wallpaper.ps1`, and `Test-RepoQuality.ps1`.
- Sample portable `pywal16` palette (`color_palettes/sample-nordic-slate.example.json`) and drop-in guides for `assets/`, `wallpapers/`, and `color_palettes/`.
- Open-source community infrastructure: `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `CHANGELOG.md`, YAML Issue Forms, PR checklist template, `.editorconfig`, `.gitattributes`, and `.markdownlint.json`.
- Hardened GitHub Actions CI workflows (`ci-quality.yml` and scheduled `external-links.yml`).

### Changed

- Updated the repository AI policy, contribution guidelines, media READMEs, issue/PR templates, and companion Wiki to explicitly prohibit AI-generated images, wallpapers, and derived palettes.
- Reframed Komorebi + whkd companion configs as an open contribution opportunity across the README, module guides, contribution instructions, feature request form, and Wiki.
- Overhauled `README.md` with clear onboarding, accurate feature status, verified upstream tool links, and consistent repository navigation.

### Removed

- Removed `fantasy-enchanted-peaks.jpg` and its derived `fantasy-enchanted-peaks.json` palette after confirming the image was AI-generated.
- Commented-out third-party boilerplate from `README.md` and temporary scratch artifacts from the companion wiki.
