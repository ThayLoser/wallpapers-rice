> [!IMPORTANT]
> **This repository is highly under development.**
>
> Updates and features will be added in the future. Please check back often for updates.
>
> **Checklist of features:**
> - [ ] Logo and image of the setup
> - [x] Explanation of what it means to have a wallpaper-driven setup
> - [x] List of software included in the setup
> - [x] List of command-line tools included in the setup
> - [ ] Software configuration files
> - [ ] Command-line tool configuration files
> - [ ] Wallpaper collection
> - [x] AI policy
> - [ ] Star history
> - [x] Credits
> - [ ] Wiki


<h1 align="center">
  <span>Wallpaper Rice</span>
</h1>

<p align="center">
  <span align="center">A <strong>wallpaper-driven setup</strong> for Windows 11, using pywal16.</span>
</p>

<h3 align="center">
  <a href="#what-it-means-to-have-a-wallpaper-driven-setup">Explanation</a>
  <span> · </span>
  <a href="#software-included">Software</a>
  <span> · </span>
  <a href="#command-line-tools-included">CLIs</a>
  <span> · </span>
</h3>

<!-- <div align="center">
    <table>
      <tr>
        <td colspan="2">
          <img width="1613" height="981" alt="image" src="https://github.com/user-attachments/assets/7952a912-7fbc-4186-b467-a08dd7e71e22" />
        </td>
      </tr>
      <tr>
        <td width="50%">
          <img width="1623" height="987" alt="image" src="https://github.com/user-attachments/assets/580bf9d6-db85-4fde-b599-82ba2a28cc51" />
        </td>
        <td width="50%">
          <img width="1623" height="987" alt="image" src="https://github.com/user-attachments/assets/64fcd709-5917-432c-a418-2e07527343d2" />
        </td>
      </tr>
    </table>
</div>
<div align="center">
    <sub>
      Adaptive themes are optional. Everything is (or will be) customizable.
    </sub>
</div> -->

<!-- > [!IMPORTANT]
> **Sonora is not a piracy tool.**
>
> Sonora is not a platform for obtaining or sharing copyrighted material. We will not implement any functions that can be used to export decrypted streams, DRM licenses, content keys, or to convert protected streams into media files.
>
> Sonora is not designed to circumvent subscriptions or other restrictions put in place by music streaming platforms. If the service demands that you have a valid subscription in order to play back their tracks, so will Sonora.
>
> Features aimed at ripping, downloading, distributing, or gaining access to protected streaming content are out of scope for the project. -->

## What it means to have a wallpaper-driven setup

The idea is to have a setup that **adapts to your wallpaper**. This means that the colors of your taskbar, software, tiling manager,... will change based on the colors of your wallpaper. It should also support **dynamic wallpapers**, meaning that if your wallpaper changes, the colors of your setup will change accordingly.

The wallpaper-driven setup is designed to be **minimalistic**. It is not about having a lot of features or options, but rather about having a clean and simple setup that works well with your wallpaper. The **speed** and **performance** of the setup is also a priority, as it should not slow down your system or consume too many resources.

## What this repository contains

* **A collection of wallpapers** that are designed to work well with the wallpaper-driven setup.
* **A set of scripts and configuration files** for multiple software that will automatically adapt to the colors of your wallpaper.
* **Guides and documentation** on how to set it all up and customize it to your liking.
* Additional **quality-of-life tweaks** that will make your Windows 11 experience more enjoyable.

## Software included:

- [YASB](https://github.com/amnweb/yasb) - A highly configurable Windows status bar written in Python.
- [Komorebi](https://github.com/komorebi) - A tiling window manager for Windows.
- [Nilesoft-Shell](https://github.com/moudey/Shell) - Powerful context menu manager for Windows File Explorer.
- [Powershell 7+](https://github.com/PowerShell/PowerShell) - PowerShell for every system!
- Chromium-based browsers - Google Chrome, Microsoft Edge, Brave, Vivaldi, Opera, [Helium Browser](https://github.com/imputnet/helium), etc.
- Firefox-based browsers - Mozilla Firefox, Waterfox, Pale Moon, [Zen Browser](https://github.com/zen-browser), etc.
- [Spicetify](https://github.com/spicetify) - Command-line tool to customize the official Spotify client. **(work in progress)**
- [Windhawk](https://github.com/ramensoftware/windhawk) - The customization marketplace for Windows programs.
- [Visual Studio Code](https://github.com/microsoft/vscode) - Open source code editor.
- [THide](https://github.com/amnweb/thide) - A lightweight Windows 10/11 application to hide/show the taskbar with system tray and CLI control

## Command-line tools included:

- [Oh My Posh](https://github.com/jandedobbeleer/oh-my-posh) - The most customisable and low-latency cross platform/shell prompt renderer.
- [Fastfetch](https://github.com/fastfetch-cli/fastfetch) - A maintained, feature-rich and performance oriented, neofetch like system information tool.
- [Cava](https://github.com/karlstav/cava) - Cross-platform Audio Visualizer
- [Yazi](https://github.com/sxyazi/yazi) - Blazing fast terminal file manager written in Rust, based on async I/O.

## AI policy

I have nothing against the usage of LLMs in the project — in fact, I use them myself. I believe that AI can speed up development in a lot of meaningful ways and be a useful tool for learning new concepts.

However, using AI cannot act as an excuse for failing to understand, review, and test the changes proposed. Furthermore, I expect communication with a real person, not a computer. This includes but is not limited to PR/issue text generation, comments in discussions, etc. A short summary of minor changes can be generated and does not need to be disclosed explicitly, but the reasoning and motivation behind a change must come from the contributor and reflect their own understanding.

Note that PRs that fail to adhere to these requirements may be rejected without further notice.

## Credits

- [MrDLingters](https://github.com/MrDLingters) - Motivated me to start this project.
- [r/unixporn](https://www.reddit.com/r/unixporn/) - For the inspiration.
- [pywal16](https://github.com/eylles/pywal16) - 16 colors fork of pywal - Generate and change color-schemes on the fly.



<!-- ## Installation

### macOS

Install with [Brew](https://brew.sh/):

```sh
brew install --cask nolight132/tap/sonora
```

After installing (thanks Apple):

```sh
xattr -dr com.apple.quarantine /Applications/Sonora.app
```


### Linux

#### Arch

Install from the AUR with your AUR helper of choice:

```sh
yay -S sonora-bin
```

`sonora-bin` installs the prebuilt release binary. `sonora` builds the same version from source
instead, which takes a while on a Rust and GPUI tree but links against your own system libraries:

```sh
yay -S sonora
```

Either `pipewire-alsa` or `pulseaudio-alsa` is required, matching your sound server.

#### Flatpak

Add the Sonora repository (updates with `flatpak update`):

```sh
flatpak install --user https://sonorahq.github.io/sonora/sonora.flatpakref
```

#### AppImage

Download the `x86_64` AppImage from the
[latest release](https://github.com/sonorahq/sonora/releases/latest), make it executable and run
it:

```sh
chmod +x sonora-*.AppImage
./sonora-*.AppImage
```

An `aarch64` build is published beside it. The AppImage carries no Vulkan driver and no ALSA
bridge, so both still come from your system. It does not update itself, but it carries its update
information, so [AppImageUpdate](https://github.com/AppImageCommunity/AppImageUpdate) or an
AppImage manager such as [AppManager](https://github.com/kem-a/AppManager) can fetch a new release
for you.

### Nix

The flake packages the latest tagged release binary or builds from source if unavailable for your platform.

```nix
inputs.sonora.url = "github:sonorahq/sonora";
```

```text
inputs.sonora.packages.${system}.default
inputs.sonora.packages.${system}.sonora (build from source)
inputs.sonora.packages.${system}.sonora-bin (prebuilt, if available)
```

You can set configuration options via the included Home Manager module under `programs.sonora`:

```nix
{
  imports = [ inputs.sonora.homeManagerModules.default ];
  programs.sonora = {
    enable = true;
    settings = {
      provider = "youtube";
      appearance.theme = "dark";
    };
  };
}
```

### Windows

#### Installer

Download and run the [installer](https://github.com/sonorahq/sonora/releases/latest/download/Sonora-Setup.exe),
or the [ARM installer](https://github.com/sonorahq/sonora/releases/latest/download/Sonora-Setup-arm64.exe)
on Windows on ARM.

#### Portable

Download the latest `windows-msvc.exe` for your architecture from [Releases](https://github.com/sonorahq/sonora/releases/latest).

## Community

Feel free to join our [Discord](https://discord.gg/a8N8Tx23rV) server and [Matrix](https://matrix.to/#/#sonora:nolight.dev) space.
Discord is the primary one, but we do have a Matrix bridge.

## AI policy

We have nothing against the usage of LLMs in the project — in fact, we use them ourselves.
We believe that AI can speed up development in a lot of meaningful ways and be a useful
tool for learning new concepts. We have also found it particularly helpful for
contributing to substantial codebases such as GPUI and librespot, where it has helped
us quickly locate the relevant parts of the code.

**However**, using AI cannot act as an excuse for failing to
understand, review, and test the changes proposed. Furthermore, we expect communication
with a real person, not a computer. This includes but is not limited to PR/issue text
generation, comments in discussions, etc. A short summary of minor changes can be
generated and does not need to be disclosed explicitly, but the reasoning and motivation
behind a change must come from the contributor and reflect their own understanding.

Note that PRs that fail to adhere to these requirements may be rejected without further notice.

AI-assisted proofreading and translation of human-written text are permitted.

## Translations -->

<!-- i18n:start -->

<!-- | Language | Translated | Coverage |
| --- | --- | --- |
| English (`en-US`) | 749/749 | 100% |
| Deutsch (`de`) | 628/749 | 84% |
| Español (`es`) | 690/749 | 92% |
| Français (`fr`) | 749/749 | 100% |
| Italiano (`it`) | 605/749 | 81% |
| Bahasa Indonesia (`id`) | 605/749 | 81% |
| 日本語 (`ja`) | 605/749 | 81% |
| Русский (`ru`) | 711/749 | 95% |
| Українська (`uk`) | 711/749 | 95% |
| Polski (`pl`) | 711/749 | 95% |
| Čeština (`cs`) | 743/749 | 99% |
| Português (Brasil) (`pt-BR`) | 605/749 | 81% |
| 简体中文 (`zh-CN`) | 605/749 | 81% |
| Türkçe (`tr`) | 605/749 | 81% |
| Shqip (`sq`) | 714/749 | 95% | -->

<!-- i18n:end -->

<!-- ## Star History

<a href="https://www.star-history.com/?repos=sonorahq%2Fsonora&type=date&logscale=&legend=top-left">
 <picture>
   <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/chart?repos=sonorahq/sonora&type=date&theme=dark&legend=top-left" />
   <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/chart?repos=sonorahq/sonora&type=date&legend=top-left" />
   <img alt="Star History Chart" src="https://api.star-history.com/chart?repos=sonorahq/sonora&type=date&legend=top-left" />
 </picture>
</a>

## Credits

Sonora is built with the help of some incredible open-source projects, including:

- [Zed](https://github.com/zed-industries/zed) — a wonderful editor (~~ab~~)used by all core team members. Conveniently provides `gpui` — their native Rust rendering stack.
- [librespot](https://github.com/librespot-org/librespot) — Spotify playback and library integration.
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) — certain YouTube ideas implemented in [ytmusic-rs](https://github.com/sonorahq/ytmusic-rs) :)

## Code signing
Sonora has applied for code signing through SignPath Foundation. Current releases are not yet signed through SignPath Foundation. If approved, signed releases will use free code signing provided by SignPath.io, with a certificate by SignPath Foundation.

## License

Copyright (C) 2026 Sonora Contributors.

Sonora is free software, released under the [GNU General Public License version
3 or later](COPYING).

Sonora is an unofficial client and is not affiliated with, endorsed by, or
sponsored by Spotify AB.

The binary also embeds the [Inter](https://github.com/rsms/inter) typeface (SIL
Open Font License 1.1) and four interchangeable icon sets:
[Lucide](https://lucide.dev) (ISC), [Iconoir](https://iconoir.com) (MIT),
[Remix Icon](https://remixicon.com) 4.8.0 (Apache 2.0) and the
[Solar](https://www.figma.com/community/file/1166831539721848736) Linear set
(CC BY 4.0, by 480 Design). Each pack keeps its licence beside its files in
`assets/icons`. `THIRD-PARTY.md` lists every bundled dependency. -->