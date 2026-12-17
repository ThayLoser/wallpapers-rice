# Curated Wallpapers

These wallpapers are picked for clear contrast and useful 16-color palettes from `pywal16`.

## Naming & Storage Conventions

- **File names**: Use lowercase kebab-case: `<category>-<name>.<jpg|png|webp>`, such as `landscape-nordic-fjord.jpg`.
- **File size**: Keep images at **5 MB or smaller** (`<= 5 MB`) so a clone stays manageable without Git LFS.
- **Resolution**: Aim for 1920x1080 or higher, with a clear difference between light and dark areas.
- **Image source**: AI-generated art and wallpapers aren’t allowed. Each image needs a verifiable human creator or photographer, source, and license.

## Attribution Table

Before adding a wallpaper, list its source and license or permission below. Each image needs its own attribution row.

| Filename | Source URL | Artist / Creator | License / Permission |
| --- | --- | --- | --- |
| [`space-black-hole.jpg`](./space-black-hole.jpg) | [MoeWalls — Sci-Fi Black Hole](https://moewalls.com/sci-fi/sci-fi-black-hole-live-wallpaper/) | Xecutioner (Steam Workshop / Wallpaper Engine; uncredited on MoeWalls) | Personal, non-commercial use (original creator retains copyright; per MoeWalls Terms) |
| [`fantasy-tarisland.jpg`](./fantasy-tarisland.jpg) | [Alpha Coders #1341331](https://wall.alphacoders.com/big.php?i=1341331), [GameWallpapers — Tarisland](https://www.gamewallpapers.com/viewwallpaper.php?wallpaper=wallpaper_tarisland_01&titel=Tarisland&nummer=01) | Tarisland — Locojoy Games (developer), Level Infinite (publisher); individual artist uncredited | Alpha Coders permits private, personal use only and directs other uses to the artist; GameWallpapers requires prior contact for redistribution outside its limited free-wallpaper exception. Permission to redistribute in this repository is not established. |
| [`landscape-golden-ridge.jpg`](./landscape-golden-ridge.jpg) | [Marek Piwnicki on Unsplash — Eng Alm, Austria](https://unsplash.com/photos/a-view-of-a-mountain-range-at-sunset-kqLv19PvijQ); [Alpha Coders #1344383 — Golden Ridge](https://wall.alphacoders.com/big.php?i=1344383) | [Marek Piwnicki](https://unsplash.com/@marekpiwnicki) | [Unsplash License](https://unsplash.com/license); permits free use and redistribution, including commercial use, subject to its restrictions |

## Testing a Wallpaper Locally

```powershell
pwsh -NoProfile -File ..\scripts\Apply-Wallpaper.ps1 -WallpaperPath ".\your-wallpaper.jpg" -WhatIf
```

See the [Wallpapers Wiki page](https://github.com/ThayLoser/wallpapers-rice/wiki/Wallpapers) for selection tips.
