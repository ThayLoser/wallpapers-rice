# Color Palettes

Find sample and exported `pywal16` JSON palettes here. Use them as references or to try a setup.

## Naming & Schema

- **File names**: Use `<theme-slug>.json`, or `*.example.json` for a reference template.
- **Wallpaper paths**: Keep local drive letters and usernames out of `"wallpaper"`. Use a portable path such as `%USERPROFILE%/Pictures/Wallpapers/sample.jpg`.
- **Source images**: Generate palettes from verified, human-made wallpapers. Don’t add palettes made from AI-generated images.
- **Required fields** (validated automatically):
  - `checksum`: string
  - `wallpaper`: portable path string
  - `alpha`: string (e.g., `"100"`)
  - `special`: `background`, `foreground`, `cursor` (`#RRGGBB`)
  - `colors`: `color0` through `color15` (`#RRGGBB`)

## Included Reference Files

- [sample-nordic-slate.example.json](./sample-nordic-slate.example.json) — Portable sample `pywal16` JSON palette matching the Getting Started example.
- [space-black-hole.json](./space-black-hole.json) — Exported `pywal16` dark palette for [`space-black-hole.jpg`](../wallpapers/space-black-hole.jpg).
- [fantasy-tarisland.json](./fantasy-tarisland.json) — Exported `pywal16` dark palette for [`fantasy-tarisland.jpg`](../wallpapers/fantasy-tarisland.jpg).
- [landscape-golden-ridge.json](./landscape-golden-ridge.json) — Exported `pywal16` dark palette for [`landscape-golden-ridge.jpg`](../wallpapers/landscape-golden-ridge.jpg).

## Previewing a Palette

Preview a saved palette without changing your wallpaper or the live `pywal16` cache:

```powershell
# Preview one palette with true-color swatches in an interactive terminal
pwsh -NoProfile -File ..\scripts\Show-Palette.ps1 -PalettePath .\landscape-golden-ridge.json

# Preview every JSON palette in this directory
pwsh -NoProfile -File ..\scripts\Show-Palette.ps1 -All
```

The preview shows the wallpaper path, foreground/background contrast, and all 16 color slots in HEX. It’s read-only. Add `-NoColor` when redirecting output or using a terminal without ANSI true-color support.
