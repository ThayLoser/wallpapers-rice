<#
.SYNOPSIS
    Non-destructive backup utility for Wallpaper Rice user configurations.
.DESCRIPTION
    Creates a timestamped backup of existing user configurations before any overwrite,
    writing a manifest.json detailing all backed-up targets.
.PARAMETER Modules
    One or more module slugs to back up.
.PARAMETER All
    Back up all recognized existing module target locations.
.PARAMETER BackupRoot
    Base directory where timestamped backup folders are created.
#>
[CmdletBinding(SupportsShouldProcess = $true)]
param(
    [string[]]$Modules,
    [switch]$All,
    [string]$BackupRoot
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

if (-not $BackupRoot) {
    $configRoot = Join-Path $env:USERPROFILE ".config"
    $BackupRoot = Join-Path $configRoot "wallpapers-rice-backups"
}

$moduleMap = [ordered]@{
    "yasb"              = (Join-Path $env:USERPROFILE ".config\yasb")
    "komorebi"          = (Join-Path $env:USERPROFILE ".config\komorebi")
    "nilesoft-shell"    = (Join-Path $env:ProgramFiles "Nilesoft Shell\imports")
    "powershell"        = (Split-Path -Parent $PROFILE)
    "chromium-browsers" = ""
    "firefox-browsers"  = (Join-Path $env:APPDATA "Mozilla\Firefox\Profiles")
    "spicetify"         = (Join-Path $env:APPDATA "spicetify")
    "windhawk"          = (Join-Path $env:ProgramData "Windhawk\ModsSource")
    "vscode"            = (Join-Path $env:APPDATA "Code\User")
    "thide"             = (Join-Path $env:USERPROFILE ".config\thide")
    "oh-my-posh"        = (Join-Path $env:USERPROFILE ".config\oh-my-posh")
    "fastfetch"         = (Join-Path $env:USERPROFILE ".config\fastfetch")
    "cava"              = (Join-Path $env:USERPROFILE ".config\cava")
    "yazi"              = (Join-Path $env:APPDATA "yazi\config")
}

if ((-not $All) -and ((-not $Modules) -or ($Modules.Count -eq 0))) {
    Write-Output "[FAIL] Specify -All or -Modules <slug1,slug2>."
    exit 2
}

$selectedSlugs = @()
if ($All) {
    $selectedSlugs = @($moduleMap.Keys)
}
else {
    foreach ($m in $Modules) {
        $key = $m.Trim().ToLowerInvariant()
        if (-not $moduleMap.Contains($key)) {
            Write-Output "[FAIL] Unknown module slug '$m'. Valid slugs: $($moduleMap.Keys -join ', ')"
            exit 2
        }
        $selectedSlugs += $key
    }
}

try {
    $timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
    $sessionDir = Join-Path $BackupRoot $timestamp
    $entries = @()

    foreach ($slug in $selectedSlugs) {
        $sourcePath = $moduleMap[$slug]
        if (-not $sourcePath) {
            Write-Output "[INFO] Skipping '$slug' (browser-managed profile; export theme/extension settings manually)"
            continue
        }
        if (-not (Test-Path -LiteralPath $sourcePath)) {
            Write-Output "[INFO] Skipping '$slug' (not found at $sourcePath)"
            continue
        }

        $destPath = Join-Path $sessionDir $slug
        if ($PSCmdlet.ShouldProcess($sourcePath, "Copy configuration to $destPath")) {
            New-Item -ItemType Directory -Path $destPath -Force | Out-Null
            Copy-Item -LiteralPath $sourcePath -Destination $destPath -Recurse -Force
            Write-Output "[OK] Backed up '$slug' -> $destPath"
        }

        $entries += [PSCustomObject]@{
            Module      = $slug
            SourcePath  = $sourcePath
            BackupPath  = $destPath
        }
    }

    if ($PSCmdlet.ShouldProcess($sessionDir, "Write backup manifest.json")) {
        New-Item -ItemType Directory -Path $sessionDir -Force | Out-Null
        $manifestPath = Join-Path $sessionDir "manifest.json"
        $manifest = [PSCustomObject]@{
            CreatedAt  = (Get-Date).ToString("o")
            BackupDir  = $sessionDir
            ItemCount  = $entries.Count
            Items      = $entries
        }
        $manifest | ConvertTo-Json -Depth 10 | Out-File -LiteralPath $manifestPath -Encoding UTF8
        Write-Output "[OK] Manifest saved: $manifestPath"
    }

    Write-Output "[OK] Backup complete ($($entries.Count) module(s) processed)."
    exit 0
}
catch {
    Write-Output "[FAIL] Backup failed: $_"
    exit 1
}
