<#
.SYNOPSIS
    Read-only preview of one or more pywal16 JSON palettes.
.DESCRIPTION
    Reads saved palette files and prints their wallpaper path, key colors,
    foreground/background contrast, and all 16 color slots. This script never
    calls wal, changes a wallpaper, or writes files.
.PARAMETER PalettePath
    Path to one exported pywal16 palette JSON file.
.PARAMETER All
    Preview every JSON palette in the repository color_palettes directory.
.PARAMETER NoColor
    Disable ANSI true-color swatches in the console output.
#>
[CmdletBinding()]
param(
    [string]$PalettePath,
    [switch]$All,
    [switch]$NoColor
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Get-ObjectPropertyValue {
    param(
        [Parameter(Mandatory = $true)]
        [object]$Object,
        [Parameter(Mandatory = $true)]
        [string]$Name,
        [Parameter(Mandatory = $true)]
        [string]$Context
    )

    $property = $Object.PSObject.Properties[$Name]
    if ($null -eq $property) {
        throw "Missing '$Name' in $Context."
    }

    return [string]$property.Value
}

function Test-HexColor {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Value
    )

    return $Value -match '^#[0-9a-fA-F]{6}$'
}

function Convert-HexToRgb {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Hex
    )

    return @(
        [Convert]::ToInt32($Hex.Substring(1, 2), 16),
        [Convert]::ToInt32($Hex.Substring(3, 2), 16),
        [Convert]::ToInt32($Hex.Substring(5, 2), 16)
    )
}

function Get-Luminance {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Hex
    )

    $rgb = @(Convert-HexToRgb -Hex $Hex)
    $channels = @()
    foreach ($component in $rgb) {
        $srgb = [double]$component / 255.0
        if ($srgb -le 0.04045) {
            $channels += $srgb / 12.92
        }
        else {
            $channels += [Math]::Pow(($srgb + 0.055) / 1.055, 2.4)
        }
    }

    return (0.2126 * $channels[0]) + (0.7152 * $channels[1]) + (0.0722 * $channels[2])
}

function Get-ContrastRatio {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Foreground,
        [Parameter(Mandatory = $true)]
        [string]$Background
    )

    $foregroundLuminance = Get-Luminance -Hex $Foreground
    $backgroundLuminance = Get-Luminance -Hex $Background
    $lighter = [Math]::Max($foregroundLuminance, $backgroundLuminance)
    $darker = [Math]::Min($foregroundLuminance, $backgroundLuminance)
    return ($lighter + 0.05) / ($darker + 0.05)
}

function Format-Ratio {
    param(
        [Parameter(Mandatory = $true)]
        [double]$Ratio
    )

    return $Ratio.ToString("0.00", [System.Globalization.CultureInfo]::InvariantCulture)
}

function Get-ColorSwatch {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Hex,
        [Parameter(Mandatory = $true)]
        [bool]$UseColor
    )

    if (-not $UseColor) {
        return "[    ]"
    }

    $rgb = @(Convert-HexToRgb -Hex $Hex)
    $escape = [char]27
    return "$escape[48;2;$($rgb[0]);$($rgb[1]);$($rgb[2])m    $escape[0m"
}

function Read-Palette {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Path
    )

    try {
        $raw = Get-Content -LiteralPath $Path -Raw -Encoding UTF8
        $source = $raw | ConvertFrom-Json -ErrorAction Stop
    }
    catch {
        throw "Unable to read palette '$Path': $($_.Exception.Message)"
    }

    if ($null -eq $source) {
        throw "Palette '$Path' is empty."
    }

    $wallpaper = Get-ObjectPropertyValue -Object $source -Name "wallpaper" -Context $Path
    if ([string]::IsNullOrWhiteSpace($wallpaper)) {
        throw "Palette '$Path' has an empty wallpaper path."
    }

    $specialProperty = $source.PSObject.Properties["special"]
    if ($null -eq $specialProperty) {
        throw "Missing 'special' in $Path."
    }

    $colorsProperty = $source.PSObject.Properties["colors"]
    if ($null -eq $colorsProperty) {
        throw "Missing 'colors' in $Path."
    }

    $background = Get-ObjectPropertyValue -Object $specialProperty.Value -Name "background" -Context "$Path.special"
    $foreground = Get-ObjectPropertyValue -Object $specialProperty.Value -Name "foreground" -Context "$Path.special"
    $cursor = Get-ObjectPropertyValue -Object $specialProperty.Value -Name "cursor" -Context "$Path.special"
    $specialColors = @{
        background = $background
        foreground = $foreground
        cursor     = $cursor
    }

    foreach ($name in $specialColors.Keys) {
        if (-not (Test-HexColor -Value $specialColors[$name])) {
            throw "Invalid color '$($specialColors[$name])' in $Path.special.$name. Expected #RRGGBB."
        }
    }

    $colors = [ordered]@{}
    for ($index = 0; $index -le 15; $index++) {
        $name = "color$index"
        $value = Get-ObjectPropertyValue -Object $colorsProperty.Value -Name $name -Context "$Path.colors"
        if (-not (Test-HexColor -Value $value)) {
            throw "Invalid color '$value' in $Path.colors.$name. Expected #RRGGBB."
        }
        $colors[$name] = $value
    }

    return [PSCustomObject]@{
        Name       = [System.IO.Path]::GetFileNameWithoutExtension($Path)
        Path       = $Path
        Wallpaper  = $wallpaper
        Background = $background
        Foreground = $foreground
        Cursor     = $cursor
        Colors     = $colors
    }
}

function Write-PalettePreview {
    param(
        [Parameter(Mandatory = $true)]
        [object]$Palette,
        [Parameter(Mandatory = $true)]
        [bool]$UseColor
    )

    $foregroundContrast = Get-ContrastRatio -Foreground $Palette.Foreground -Background $Palette.Background

    Write-Output ""
    Write-Output "=== $($Palette.Name) ==="
    Write-Output "File: $($Palette.Path)"
    Write-Output "Wallpaper: $($Palette.Wallpaper)"
    Write-Output "Background: $($Palette.Background)"
    Write-Output "Foreground: $($Palette.Foreground)"
    Write-Output "Cursor: $($Palette.Cursor)"
    Write-Output "Foreground/background contrast: $(Format-Ratio -Ratio $foregroundContrast):1"
    Write-Output "Swatches:"

    for ($index = 0; $index -le 15; $index++) {
        $name = "color$index"
        $value = $Palette.Colors[$name]
        $swatch = Get-ColorSwatch -Hex $value -UseColor $UseColor
        $contrast = Get-ContrastRatio -Foreground $value -Background $Palette.Background
        $ratioText = Format-Ratio -Ratio $contrast
        Write-Output ("  {0,-7} {1} {2}  contrast on background {3}:1" -f $name, $swatch, $value, $ratioText)
    }
}

try {
    $hasPalettePath = -not [string]::IsNullOrWhiteSpace($PalettePath)
    if ($All -and $hasPalettePath) {
        throw "Use either -PalettePath <file> or -All, not both."
    }
    if ((-not $All) -and (-not $hasPalettePath)) {
        throw "Specify -PalettePath <file> or -All."
    }

    $palettePaths = @()
    if ($All) {
        $repoRoot = Split-Path -Parent $PSScriptRoot
        $paletteRoot = Join-Path $repoRoot "color_palettes"
        if (-not (Test-Path -LiteralPath $paletteRoot -PathType Container)) {
            throw "Palette directory not found: $paletteRoot"
        }

        $palettePaths = @(
            Get-ChildItem -LiteralPath $paletteRoot -Filter "*.json" -File |
                Sort-Object -Property Name |
                Select-Object -ExpandProperty FullName
        )
        if ($palettePaths.Count -eq 0) {
            throw "No JSON palettes found in $paletteRoot"
        }
    }
    else {
        if (-not (Test-Path -LiteralPath $PalettePath -PathType Leaf)) {
            throw "Palette file not found: $PalettePath"
        }
        $resolvedPath = (Resolve-Path -LiteralPath $PalettePath).Path
        if ([System.IO.Path]::GetExtension($resolvedPath).ToLowerInvariant() -ne ".json") {
            throw "Palette file must use the .json extension: $resolvedPath"
        }
        $palettePaths = @($resolvedPath)
    }

    $supportsVirtualTerminal = $false
    if ($Host.UI) {
        $supportsVirtualTerminal = [bool]$Host.UI.SupportsVirtualTerminal
    }
    $useColor = (-not $NoColor) -and (-not $env:NO_COLOR) -and (-not [Console]::IsOutputRedirected) -and $supportsVirtualTerminal

    foreach ($path in $palettePaths) {
        $palette = Read-Palette -Path $path
        Write-PalettePreview -Palette $palette -UseColor $useColor
    }

    Write-Output ""
    Write-Output "[OK] Previewed $($palettePaths.Count) palette(s)."
    exit 0
}
catch {
    Write-Output "[FAIL] $($_.Exception.Message)"
    exit 1
}
