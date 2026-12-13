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
| [`fantasy-tarisland.jpg`](./fantasy-tarisland.jpg) | [Alpha Coders #1341331](https://wall.alphacoders.com/big.php?i=1341331), [GameWallpapers — Tarisland](https://www.gamewallpapers.com/viewwallpaper.php?wallpaper=wallpaper_tarisland_01&titel=Tarisland&nummer=01) | Tarisland — Locojoy Games (developer), Level Infinite (publisher); individual artist uncredited | Copyright retained by the respective rights holders; redistribution permission not established |
| [`landscape-golden-ridge.jpg`](./landscape-golden-ridge.jpg) | [Unsplash — Mountain In The Mountains](https://unsplash.com/photos/a-view-of-a-mountain-range-at-sunset-kqLv19PvijQ), [Alpha Coders #1344383 — Golden Ridge](https://wall.alphacoders.com/big.php?i=1344383) | [Marek Piwnicki](https://unsplash.com/@marekpiwnicki) | [Unsplash License](https://unsplash.com/license); free use and redistribution, including commercial use; no unmodified resale or competing image service |

**Provenance for `landscape-golden-ridge.jpg`:** The supplied image visually matches Marek Piwnicki's photograph of Eng Alm, Austria, on Unsplash. The original photo page lists a Canon EOS R6, 135 mm, f/6.3, 1/100 s, ISO 100, and dimensions of 5179×2913. Alpha Coders credits the same photographer.

**Provenance pending for `fantasy-tarisland.jpg`:** The supplied file is byte-identical to Alpha Coders #1341331 and matches the GameWallpapers preview. An original artist credit and evidence of non-AI production remain unverified. Resolve provenance and redistribution permission before publishing this wallpaper or its derived palette.

## Testing a Wallpaper Locally

```powershell
pwsh -NoProfile -File ..\scripts\Apply-Wallpaper.ps1 -WallpaperPath ".\your-wallpaper.jpg" -WhatIf
```

See the [Wallpapers Wiki page](https://github.com/ThayLoser/wallpapers-rice/wiki/Wallpapers) for selection tips.
