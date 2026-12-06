<#
.SYNOPSIS
    Read-only prerequisite checker for Wallpaper Rice on Windows 11/10.
.DESCRIPTION
    Verifies PowerShell 7+, Python 3.5+, ImageMagick (magick), and pywal16 (wal),
    and optionally inspects supported software and CLI binaries in PATH.
.PARAMETER Json
    Emit structured JSON output instead of human-readable lines.
.PARAMETER IncludeOptional
    Include optional desktop software and CLI tools in the report.
#>
[CmdletBinding()]
param(
    [switch]$Json,
    [switch]$IncludeOptional
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Continue"

function Get-ToolCommandStatus {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Name,
        [Parameter(Mandatory = $true)]
        [string]$CommandName,
        [Parameter(Mandatory = $true)]
        [string]$InstallHint,
        [bool]$Required = $true
    )

    $cmd = Get-Command -Name $CommandName -ErrorAction SilentlyContinue
    $found = $null -ne $cmd
    $location = ""
    if ($found) {
        $location = $cmd.Source
    }

    return [PSCustomObject]@{
        Name        = $Name
        Command     = $CommandName
        Required    = $Required
        Available   = $found
        Location    = $location
        InstallHint = $InstallHint
    }
}

try {
    $osCaption = [System.Environment]::OSVersion.VersionString
    $osBuild = [System.Environment]::OSVersion.Version.Build
    $isWin11 = $osBuild -ge 22000
    $psVersion = $PSVersionTable.PSVersion
    $psOk = $psVersion.Major -ge 7

    $pythonStatus = Get-ToolCommandStatus -Name "Python 3.5+" -CommandName "python" -InstallHint "winget install Python.Python.3.12"
    if ($pythonStatus.Available) {
        $pyVerRaw = (& python --version 2>&1) -join " "
        if ($pyVerRaw -match 'Python\s+(\d+)\.(\d+)') {
            $pyMajor = [int]$matches[1]
            $pyMinor = [int]$matches[2]
            if (($pyMajor -lt 3) -or (($pyMajor -eq 3) -and ($pyMinor -lt 5))) {
                $pythonStatus.Available = $false
            }
        }
    }

    $magickStatus = Get-ToolCommandStatus -Name "ImageMagick" -CommandName "magick" -InstallHint "winget install ImageMagick.ImageMagick"
    $walStatus = Get-ToolCommandStatus -Name "pywal16" -CommandName "wal" -InstallHint "pip install pywal16"

    $coreChecks = @(
        [PSCustomObject]@{
            Name        = "PowerShell 7+"
            Command     = "pwsh"
            Required    = $true
            Available   = $psOk
            Location    = $psVersion.ToString()
            InstallHint = "winget install Microsoft.PowerShell"
        },
        $pythonStatus,
        $magickStatus,
        $walStatus
    )

    $optionalChecks = @()
    if ($IncludeOptional) {
        $optionalDefs = @(
            @{ Name = "YASB"; Command = "yasb"; Hint = "winget install AmN.yasb" },
            @{ Name = "Komorebi"; Command = "komorebic"; Hint = "winget install LGUG2Z.komorebi" },
            @{ Name = "Oh My Posh"; Command = "oh-my-posh"; Hint = "winget install JanDeDobbeleer.OhMyPosh" },
            @{ Name = "Fastfetch"; Command = "fastfetch"; Hint = "winget install Fastfetch-cli.Fastfetch" },
            @{ Name = "Cava"; Command = "cava"; Hint = "scoop install cava" },
            @{ Name = "Yazi"; Command = "yazi"; Hint = "winget install sxyazi.yazi" },
            @{ Name = "Spicetify (WIP)"; Command = "spicetify"; Hint = "https://github.com/spicetify/cli" },
            @{ Name = "VS Code"; Command = "code"; Hint = "winget install Microsoft.VisualStudioCode" }
        )
        foreach ($def in $optionalDefs) {
            $optionalChecks += Get-ToolCommandStatus -Name $def.Name -CommandName $def.Command -InstallHint $def.Hint -Required $false
        }
    }

    $missingCore = @($coreChecks | Where-Object { -not $_.Available })
    $allCoreOk = ($missingCore.Count -eq 0)

    if ($Json) {
        $payload = [PSCustomObject]@{
            OS              = $osCaption
            IsWindows11     = $isWin11
            CoreReady       = $allCoreOk
            CoreChecks      = $coreChecks
            OptionalChecks  = $optionalChecks
        }
        $payload | ConvertTo-Json -Depth 10
    }
    else {
        if ($isWin11) {
            Write-Output "[OK] OS: $osCaption (Windows 11 primary platform)"
        }
        else {
            Write-Output "[WARN] OS: $osCaption (Windows 11 is primary; Windows 10 has limited styling support)"
        }

        foreach ($c in $coreChecks) {
            if ($c.Available) {
                Write-Output "[OK] $($c.Name): $($c.Location)"
            }
            else {
                Write-Output "[FAIL] $($c.Name) missing -> install via: $($c.InstallHint)"
            }
        }

        if ($IncludeOptional) {
            foreach ($o in $optionalChecks) {
                if ($o.Available) {
                    Write-Output "[OK] Optional $($o.Name): $($o.Location)"
                }
                else {
                    Write-Output "[INFO] Optional $($o.Name) not found in PATH ($($o.InstallHint))"
                }
            }
        }

        if ($allCoreOk) {
            Write-Output "[OK] All core prerequisites are satisfied."
        }
        else {
            Write-Output "[FAIL] Missing $($missingCore.Count) core prerequisite(s)."
        }
    }

    if ($allCoreOk) {
        exit 0
    }
    exit 1
}
catch {
    Write-Error "[FAIL] Unexpected error checking prerequisites: $_"
    exit 1
}
