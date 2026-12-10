# Color Palettes

This directory holds lightweight sample and exported `pywal16` JSON color palettes for quick reference and testing.

## Naming & Schema

- **Naming**: `<theme-slug>.json` (or `*.example.json` for reference templates).
- **Portable paths**: Never include personal drive letters or local usernames inside `"wallpaper"` (use placeholders such as `%USERPROFILE%/Pictures/Wallpapers/sample.jpg`).
- **Required fields** (validated automatically):
  - `checksum`: string
  - `wallpaper`: portable path string
  - `alpha`: string (e.g., `"100"`)
  - `special`: `background`, `foreground`, `cursor` (`#RRGGBB`)
  - `colors`: `color0` through `color15` (`#RRGGBB`)

## Included Reference Files

- [sample-nordic-slate.example.json](./sample-nordic-slate.example.json) — Portable sample `pywal16` JSON palette matching the Getting Started example.
- [space-black-hole.json](./space-black-hole.json) — Exported `pywal16` dark palette for [`space-black-hole.jpg`](../wallpapers/space-black-hole.jpg).
- [fantasy-enchanted-peaks.json](./fantasy-enchanted-peaks.json) — Exported `pywal16` dark palette for [`fantasy-enchanted-peaks.jpg`](../wallpapers/fantasy-enchanted-peaks.jpg).
