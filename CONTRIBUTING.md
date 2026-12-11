# Contributing to Wallpaper Rice

Thank you for your interest in contributing to **Wallpaper Rice**. This project thrives on clean, lightweight, and well-tested Windows 11 customizations.

## Before You Start

- Read the [Code of Conduct](./CODE_OF_CONDUCT.md).
- Review [What to contribute](https://github.com/ThayLoser/wallpapers-rice/wiki/What-to-contribute) on the Wiki for open priorities.
- Check existing [Issues](https://github.com/ThayLoser/wallpapers-rice/issues) and [Discussions](https://github.com/ThayLoser/wallpapers-rice/discussions) to avoid duplicate work.

## Komorebi + whkd Contributions

Contributions of tested Komorebi + whkd configs would be appreciated. The [Komorebi module](./configs/software/komorebi/README.md#contributions-welcome) is a documentation slot awaiting contributions. YASB already includes optional Komorebi controls and workspace widgets, but companion configs are not included.

A contribution should include sanitized `komorebi.json`, any required application rules, and `whkdrc`, with documented config paths, keybindings, installation steps, and the versions tested on Windows 11. Verify startup, workspace switching, and YASB controls. If you include `pywal16` border colors, provide the required template or reload steps and verify a wallpaper change updates them.

## Development & PR Workflow

1. **Fork & Branch**: Create a focused branch from `main` (e.g., `feat/yasb-pywal-template` or `docs/fix-komorebi-links`).
2. **Stay Modular**: Place tool configurations inside `configs/software/<slug>/` or `configs/cli/<slug>/`.
3. **Use Portable Paths**: Always use environment variables (`%USERPROFILE%`, `%APPDATA%`, `$env:USERPROFILE`, `$PROFILE`) instead of hardcoded local usernames or drive letters.
4. **Wallpapers & Palettes**:
   - Keep wallpapers optimized (`<= 5 MB`), named `<category>-<name>.<jpg|png|webp>`, verified as human-made artwork or authentic photography (**no AI-generated images or wallpapers**), and record source, creator, and license in [`wallpapers/README.md`](./wallpapers/README.md).
   - Keep sample palettes lightweight, free of personal paths, and derived only from non-AI-generated wallpapers under [`color_palettes/`](./color_palettes/README.md).
5. **Commit Conventions**: Follow [Conventional Commits](https://www.conventionalcommits.org/) (`feat:`, `fix:`, `docs:`, `chore:`, `refactor:`) so updates map cleanly to [`CHANGELOG.md`](./CHANGELOG.md).

## Local Verification Requirements

Before opening a Pull Request:

1. Back up your local configuration first:

   ```powershell
   pwsh -NoProfile -File .\scripts\Backup-Configs.ps1 -All
   ```

2. Test configuration or script changes live on **Windows 11** using `wal -i <image>` or `scripts/Apply-Wallpaper.ps1`.
3. Run the deterministic repository quality validator:

   ```powershell
   pwsh -NoProfile -File .\scripts\Test-RepoQuality.ps1 -RepoPath .
   ```

   If your change also updates the companion Wiki, verify cross-repository synchronization with `-WikiPath ..\wallpapers-rice.wiki`.

## AI Policy

AI/LLM tools are welcome to assist with drafting, scripting, and learning. However:

- **Understanding & Testing**: Using AI is never an excuse for failing to understand, review, and test your proposed changes on a real Windows environment.
- **Human Communication**: Pull request descriptions, issue reports, and discussion comments must reflect genuine human reasoning and motivation from the contributor—not unedited AI-generated filler.
- **No AI-Generated Images or Wallpapers**: AI-generated wallpapers, artwork, banners, and screenshots—as well as color palettes derived from them—are strictly prohibited anywhere in the repository (`wallpapers/`, `assets/`, `configs/`, `color_palettes/`). Verify provenance before submitting.

Pull requests that fail to meet these standards may be rejected without further notice.
