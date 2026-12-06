<#
.SYNOPSIS
    Safe wrapper to generate a pywal16 color palette from a wallpaper image.
.DESCRIPTION
    Validates the image path and pywal16 availability, invokes wal with requested flags,
    verifies palette generation under %USERPROFILE%\.cache\wal\colors.json, and prints
    downstream reload hints unless -SkipReload is specified.
.PARAMETER WallpaperPath
    Path to a .jpg, .jpeg, .png, or .webp image file.
.PARAMETER Light
    Generate a light color palette (passes -l to wal).
.PARAMETER SkipWallpaperSet
    Generate palette without changing the desktop wallpaper (passes -n to wal).
.PARAMETER SkipReload
    Skip printing post-generation downstream app reload hints.
#>
[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [Parameter(Mandatory = $true)]
    [string]$WallpaperPath,
    [switch]$Light,
    [switch]$SkipWallpaperSet,
    [switch]$SkipReload
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$allowedExtensions = @(".jpg", ".jpeg", ".png", ".webp")

try {
    if (-not (Test-Path -LiteralPath $WallpaperPath -PathType Leaf)) {
        Write-Output "[FAIL] Wallpaper file not found: $WallpaperPath"
        exit 1
    }

    $resolved = (Resolve-Path -LiteralPath $WallpaperPath).Path
    $ext = [System.IO.Path]::GetExtension($resolved).ToLowerInvariant()
    if ($allowedExtensions -notcontains $ext) {
        Write-Output "[FAIL] Unsupported image format '$ext'. Allowed: $($allowedExtensions -join ', ')"
        exit 1
    }

    $walCmd = Get-Command -Name "wal" -ErrorAction SilentlyContinue
    if ((-not $walCmd) -and (-not $WhatIfPreference)) {
        Write-Output "[FAIL] 'wal' command not found. Install pywal16 via: pip install pywal16"
        exit 1
    }

    $walArgs = @("-i", $resolved)
    if ($Light) {
        $walArgs += "-l"
    }
    if ($SkipWallpaperSet) {
        $walArgs += "-n"
    }

    $argPreview = $walArgs -join " "
    if ($PSCmdlet.ShouldProcess($resolved, "Run pywal16: wal $argPreview")) {
        & wal @walArgs
        if ($LASTEXITCODE -ne 0) {
            Write-Output "[FAIL] pywal16 exited with code $LASTEXITCODE."
            exit 1
        }

        $walCacheDir = Join-Path $env:USERPROFILE ".cache\wal"
        $colorsJson = Join-Path $walCacheDir "colors.json"
        if (-not (Test-Path -LiteralPath $colorsJson -PathType Leaf)) {
            Write-Output "[FAIL] Expected palette file missing: $colorsJson"
            exit 1
        }

        Write-Output "[OK] Palette generated at $walCacheDir"
        if (-not $SkipReload) {
            Write-Output "[INFO] Reload downstream apps (YASB, Komorebi, PowerShell, VS Code) to apply updated palette."
        }
    }
    else {
        Write-Output "[INFO] Dry-run complete for wallpaper: $resolved"
    }

    exit 0
}
catch {
    Write-Output "[FAIL] Unexpected error applying wallpaper: $_"
    exit 1
}
