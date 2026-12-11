# Curated Wallpapers

This directory stores curated wallpapers selected to produce clean, high-contrast 16-color palettes with `pywal16`.

## Naming & Storage Conventions

- **Filename format**: `<category>-<name>.<jpg|png|webp>` (lowercase kebab-case, e.g., `landscape-nordic-fjord.jpg`).
- **File size target**: Optimize images to **5 MB or smaller** (`<= 5 MB`) before committing so cloning stays fast without Git LFS.
- **Resolution**: Prefer 1920x1080 (1080p) or higher with clear foreground/background contrast.
- **No AI-generated images**: AI-generated wallpapers and artwork are strictly not allowed. Every committed wallpaper must be verified human-made artwork or authentic photography with traceable source, creator, and license details.

## Attribution Table

Every wallpaper committed to this directory **must** be listed below with source and license/permission details before a pull request can be merged.

| Filename | Source URL | Artist / Creator | License / Permission |
|---|---|---|---|
| [`space-black-hole.jpg`](./space-black-hole.jpg) | [MoeWalls — Sci-Fi Black Hole](https://moewalls.com/sci-fi/sci-fi-black-hole-live-wallpaper/) | Xecutioner (Steam Workshop / Wallpaper Engine; uncredited on MoeWalls) | Personal, non-commercial use (original creator retains copyright; per MoeWalls Terms) |

## Testing a Wallpaper Locally

```powershell
pwsh -NoProfile -File ..\scripts\Apply-Wallpaper.ps1 -WallpaperPath ".\your-wallpaper.jpg" -WhatIf
```

See the [Wallpapers Wiki page](https://github.com/ThayLoser/wallpapers-rice/wiki/Wallpapers) for selection tips.
