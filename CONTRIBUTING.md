# Contributing to Wallpaper Rice

Thanks for stopping by. Wallpaper Rice is a collection of Windows 11 customizations that you can try one at a time or use together.

## Before You Start

- Read the [Code of Conduct](./CODE_OF_CONDUCT.md).
- Review [What to contribute](https://github.com/ThayLoser/wallpapers-rice/wiki/What-to-contribute) on the Wiki for open priorities.
- Check existing [Issues](https://github.com/ThayLoser/wallpapers-rice/issues) and [Discussions](https://github.com/ThayLoser/wallpapers-rice/discussions) to avoid duplicate work.

## Komorebi + whkd Contributions

The [Komorebi module](./configs/software/komorebi/README.md#contributions-welcome) has setup notes, but no config files yet. Tested Komorebi + whkd configs are welcome. YASB already has optional controls and workspace widgets for them.

Include a sanitized `komorebi.json`, any application rules it needs, and a `whkdrc`. Document config paths, keybindings, installation steps, and the versions you tested on Windows 11. Check startup, workspace switching, and the YASB controls. If your setup uses `pywal16` border colors, include the template or reload steps and check that changing the wallpaper updates them.

## Development & PR Workflow

1. Fork the repo and make a focused branch from `main`, such as `feat/yasb-pywal-template` or `docs/fix-komorebi-links`.
2. Keep each tool’s config in `configs/software/<slug>/` or `configs/cli/<slug>/`.
3. Use portable paths (`%USERPROFILE%`, `%APPDATA%`, `$env:USERPROFILE`, `$PROFILE`). Don’t include local usernames or drive letters.
4. For wallpapers and palettes:
   - Keep wallpapers at `<= 5 MB`. Name them `<category>-<name>.<jpg|png|webp>`, verify they’re human-made artwork or authentic photography, and add the source, creator, and license to [`wallpapers/README.md`](./wallpapers/README.md). AI-generated images and wallpapers aren’t allowed.
   - Keep sample palettes small, remove personal paths, and derive them only from non-AI-generated wallpapers. See [`color_palettes/`](./color_palettes/README.md).
5. Use [Conventional Commits](https://www.conventionalcommits.org/) (`feat:`, `fix:`, `docs:`, `chore:`, `refactor:`) so the changelog can group changes by type.

## Local Verification Requirements

Before you open a pull request:

1. Back up your local configuration first:

   ```powershell
   pwsh -NoProfile -File .\scripts\Backup-Configs.ps1 -All
   ```

2. Test configuration or script changes live on **Windows 11** using `wal -i <image>` or `scripts/Apply-Wallpaper.ps1`.
3. Run the deterministic repository quality validator:

   ```powershell
   pwsh -NoProfile -File .\scripts\Test-RepoQuality.ps1 -RepoPath .
   ```

    If you also changed the Wiki, add `-WikiPath ..\wallpapers-rice.wiki` to check links and keep tool references in sync.

## AI Policy

AI tools can help with drafting, scripting, and learning. You’re still responsible for what you submit:

- Understand, review, and test your changes on Windows before submitting them.
- Write pull request descriptions, issue reports, and discussion comments in your own voice. Explain your reasoning; don’t paste unedited AI filler.
- **No AI-generated images or wallpapers**: AI-generated wallpapers, artwork, banners, screenshots, and palettes derived from them are prohibited throughout the repo (`wallpapers/`, `assets/`, `configs/`, `color_palettes/`). Check provenance before submitting.

Pull requests that miss these rules may be closed without notice.
