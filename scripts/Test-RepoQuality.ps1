<#
.SYNOPSIS
    Deterministic quality, link, syntax, and sync validator for Wallpaper Rice.
.DESCRIPTION
    Validates local hygiene, JSON/YAML/PowerShell syntax, internal Markdown links and
    heading anchors, secret exposure, and 1:1 tool/wiki synchronization.
.PARAMETER RepoPath
    Path to the main wallpapers-rice repository root.
.PARAMETER WikiPath
    Optional path to the companion wallpapers-rice.wiki repository root.
.PARAMETER Json
    Output structured JSON findings instead of human-readable console lines.
#>
[CmdletBinding()]
param(
    [string]$RepoPath,
    [string]$WikiPath,
    [switch]$Json
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

if (-not $RepoPath) {
    $RepoPath = Split-Path -Parent $PSScriptRoot
}
if (-not (Test-Path -LiteralPath $RepoPath -PathType Container)) {
    Write-Output "[FAIL] RepoPath not found: $RepoPath"
    exit 2
}
$RepoPath = (Resolve-Path -LiteralPath $RepoPath).Path

$wikiExplicit = [bool]$WikiPath
if (-not $WikiPath) {
    $parentDir = Split-Path -Parent $RepoPath
    $siblingWiki = Join-Path $parentDir "wallpapers-rice.wiki"
    if (Test-Path -LiteralPath $siblingWiki -PathType Container) {
        $WikiPath = (Resolve-Path -LiteralPath $siblingWiki).Path
    }
}
elseif (-not (Test-Path -LiteralPath $WikiPath -PathType Container)) {
    Write-Output "[FAIL] WikiPath not found: $WikiPath"
    exit 2
}
else {
    $WikiPath = (Resolve-Path -LiteralPath $WikiPath).Path
}

$findings = New-Object System.Collections.Generic.List[object]

function Add-Finding {
    param(
        [string]$CheckName,
        [string]$Scope,
        [string]$Severity,
        [string]$FilePath,
        [int]$Line,
        [string]$Message
    )
    $findings.Add([PSCustomObject]@{
        CheckName = $CheckName
        Scope     = $Scope
        Severity  = $Severity
        FilePath  = $FilePath
        Line      = $Line
        Message   = $Message
    })
}

function Get-RepoFiles {
    param([string]$RootPath)
    $all = Get-ChildItem -LiteralPath $RootPath -Recurse -File -Force
    return @($all | Where-Object { $_.FullName -notmatch '[\\/]\.git([\\/]|$)' })
}

function Get-RelativePathSafe {
    param([string]$BasePath, [string]$FullPath)
    $normBase = $BasePath.TrimEnd('\', '/') + [System.IO.Path]::DirectorySeparatorChar
    if ($FullPath.StartsWith($normBase, [System.StringComparison]::OrdinalIgnoreCase)) {
        return $FullPath.Substring($normBase.Length).Replace('\', '/')
    }
    return $FullPath.Replace('\', '/')
}

function ConvertTo-GitHubSlug {
    param([string]$HeadingText)
    $clean = $HeadingText -replace '`([^`]*)`', '$1'
    $clean = $clean -replace '\[([^\]]+)\]\([^\)]+\)', '$1'
    $clean = $clean -replace '<[^>]+>', ''
    $clean = $clean.Trim().ToLowerInvariant()
    $clean = [regex]::Replace($clean, '[^\p{L}\p{N}\s\-_]', '')
    $clean = $clean -replace '\s', '-'
    return $clean
}

function Get-MarkdownHeadings {
    param([string[]]$Lines)
    $slugs = New-Object System.Collections.Generic.HashSet[string]
    $counts = @{}
    $inFence = $false
    foreach ($line in $Lines) {
        if ($line -match '^\s*(```|~~~)') {
            $inFence = -not $inFence
            continue
        }
        if ($inFence) { continue }

        $headingText = $null
        if ($line -match '^\s{0,3}#{1,6}\s+(.+?)\s*#*\s*$') {
            $headingText = $matches[1]
        }
        elseif ($line -match '<h[1-6][^>]*>\s*(?:<span>)?([^<]+)(?:</span>)?\s*</h[1-6]>') {
            $headingText = $matches[1]
        }

        if ($headingText) {
            $base = ConvertTo-GitHubSlug -HeadingText $headingText
            if ($base) {
                if ($counts.ContainsKey($base)) {
                    $counts[$base] = $counts[$base] + 1
                    $slug = "$base-$($counts[$base])"
                }
                else {
                    $counts[$base] = 0
                    $slug = $base
                }
                $null = $slugs.Add($slug)
            }
        }
    }
    return $slugs
}

function Test-ScopeHygieneAndSyntax {
    param(
        [string]$RootPath,
        [string]$ScopeName
    )
    $files = Get-RepoFiles -RootPath $RootPath
    $scratchExact = @("diff.txt", "thumbs.db", ".ds_store")
    $scratchExts = @(".tmp", ".bak", ".temp")
    $secretExts = @(".pem", ".key")
    $secretNames = @(".env", "credentials.json")
    $textExts = @(".md", ".json", ".yml", ".yaml", ".ps1", ".txt", ".nss", ".css")

    $debrisTokens = @("sonorahq", "Sonora Contributors", "nolight132", "ytmusic-rs")
    $secretRegex = '(ghp_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY-----)'
    $personalPathRegex = '(?i)(?:[A-Z]:[/\\]Art[/\\]|C:[/\\]Users[/\\](?!<username>|User\b|YourName\b)[A-Za-z0-9._-]+[/\\])'

    # Check if PyYAML is available once
    $hasPyYaml = $false
    $pyCmd = Get-Command -Name "python" -ErrorAction SilentlyContinue
    if ($pyCmd) {
        $null = & python -c "import yaml" 2>$null
        if ($LASTEXITCODE -eq 0) {
            $hasPyYaml = $true
        }
    }

    foreach ($file in $files) {
        $rel = Get-RelativePathSafe -BasePath $RootPath -FullPath $file.FullName
        $lowerName = $file.Name.ToLowerInvariant()
        $ext = $file.Extension.ToLowerInvariant()
        $isSelf = ($rel -eq "scripts/Test-RepoQuality.ps1")

        # 1. NoScratchFiles
        if (($scratchExact -contains $lowerName) -or ($scratchExts -contains $ext)) {
            Add-Finding -CheckName "NoScratchFiles" -Scope $ScopeName -Severity "Error" -FilePath $rel -Line 0 -Message "Forbidden scratch or OS artifact '$($file.Name)'."
        }

        # 2. Forbidden secret files
        if (($secretNames -contains $lowerName) -or ($lowerName.StartsWith(".env.")) -or ($secretExts -contains $ext)) {
            Add-Finding -CheckName "NoSecrets" -Scope $ScopeName -Severity "Error" -FilePath $rel -Line 0 -Message "Forbidden secret file '$($file.Name)'."
        }

        # 3. JSON syntax
        if ($ext -eq ".json") {
            try {
                $rawJson = Get-Content -LiteralPath $file.FullName -Raw -Encoding UTF8
                $null = $rawJson | ConvertFrom-Json -ErrorAction Stop
            }
            catch {
                Add-Finding -CheckName "JsonSyntax" -Scope $ScopeName -Severity "Error" -FilePath $rel -Line 0 -Message "Invalid JSON syntax: $_"
            }
        }

        # 4. YAML syntax
        if (($ext -eq ".yml") -or ($ext -eq ".yaml")) {
            $yamlLines = Get-Content -LiteralPath $file.FullName -Encoding UTF8
            $lineNo = 0
            $yamlStructuralErr = $false
            foreach ($yl in $yamlLines) {
                $lineNo++
                if ($yl -match '^\t+') {
                    Add-Finding -CheckName "YamlSyntax" -Scope $ScopeName -Severity "Error" -FilePath $rel -Line $lineNo -Message "YAML contains leading tab indentation."
                    $yamlStructuralErr = $true
                }
            }
            if ($hasPyYaml -and (-not $yamlStructuralErr)) {
                $pyErr = (& python -c "import yaml, sys; yaml.safe_load(open(sys.argv[1], encoding='utf-8'))" $file.FullName 2>&1) -join " "
                if ($LASTEXITCODE -ne 0) {
                    Add-Finding -CheckName "YamlSyntax" -Scope $ScopeName -Severity "Error" -FilePath $rel -Line 0 -Message "Invalid YAML syntax: $pyErr"
                }
            }
            elseif (-not $yamlStructuralErr) {
                $rawYaml = Get-Content -LiteralPath $file.FullName -Raw -Encoding UTF8
                if ($rawYaml -match ':\s*\[[^\]\r\n]*$') {
                    Add-Finding -CheckName "YamlSyntax" -Scope $ScopeName -Severity "Error" -FilePath $rel -Line 0 -Message "Unclosed YAML inline sequence bracket."
                }
            }
        }

        # 5. PowerShell AST syntax
        if ($ext -eq ".ps1") {
            $tokens = $null
            $parseErrors = $null
            $null = [System.Management.Automation.Language.Parser]::ParseFile($file.FullName, [ref]$tokens, [ref]$parseErrors)
            if ($parseErrors -and ($parseErrors.Count -gt 0)) {
                foreach ($pe in $parseErrors) {
                    Add-Finding -CheckName "PowerShellSyntax" -Scope $ScopeName -Severity "Error" -FilePath $rel -Line $pe.Extent.StartLineNumber -Message "PowerShell syntax error: $($pe.Message)"
                }
            }
        }

        # 6. Text content checks (skip validator self to avoid matching its own regex literals)
        if (($textExts -contains $ext) -and (-not $isSelf)) {
            $lines = Get-Content -LiteralPath $file.FullName -Encoding UTF8
            $ln = 0
            foreach ($line in $lines) {
                $ln++
                if ($line -match $personalPathRegex) {
                    Add-Finding -CheckName "NoPersonalPaths" -Scope $ScopeName -Severity "Error" -FilePath $rel -Line $ln -Message "Hardcoded personal path detected."
                }
                if ($line -match $secretRegex) {
                    Add-Finding -CheckName "NoSecrets" -Scope $ScopeName -Severity "Error" -FilePath $rel -Line $ln -Message "Potential secret or private key material detected."
                }
                foreach ($token in $debrisTokens) {
                    if ($line.IndexOf($token, [System.StringComparison]::OrdinalIgnoreCase) -ge 0) {
                        Add-Finding -CheckName "NoThirdPartyTemplateDebris" -Scope $ScopeName -Severity "Error" -FilePath $rel -Line $ln -Message "Leftover third-party template reference '$token'."
                    }
                }
            }
        }
    }

    # 7. Markdown internal links and anchors
    $mdFiles = @($files | Where-Object { $_.Extension.ToLowerInvariant() -eq ".md" })
    foreach ($md in $mdFiles) {
        $rel = Get-RelativePathSafe -BasePath $RootPath -FullPath $md.FullName
        $lines = Get-Content -LiteralPath $md.FullName -Encoding UTF8
        $headings = Get-MarkdownHeadings -Lines $lines
        $mdDir = Split-Path -Parent $md.FullName
        $inFence = $false
        $ln = 0

        foreach ($line in $lines) {
            $ln++
            if ($line -match '^\s*(```|~~~)') {
                $inFence = -not $inFence
                continue
            }
            if ($inFence) { continue }

            $cleanLine = [regex]::Replace($line, '`[^`]+`', '')
            $mdMatches = [regex]::Matches($cleanLine, '!?\[[^\]]*\]\(([^)\s]+)(?:\s+"[^"]*")?\)')
            $htmlMatches = [regex]::Matches($cleanLine, 'href="([^"]+)"')
            $targets = New-Object System.Collections.Generic.List[string]
            foreach ($m in $mdMatches) { $targets.Add($m.Groups[1].Value.Trim()) }
            foreach ($h in $htmlMatches) { $targets.Add($h.Groups[1].Value.Trim()) }

            foreach ($target in $targets) {
                if (-not $target) { continue }
                if ($target -match '^(https?://|mailto:)') { continue }

                if ($target.StartsWith("#")) {
                    $anchor = $target.Substring(1).ToLowerInvariant()
                    if (-not $headings.Contains($anchor)) {
                        Add-Finding -CheckName "InternalLinksAndAnchors" -Scope $ScopeName -Severity "Error" -FilePath $rel -Line $ln -Message "Broken internal anchor '#$anchor'."
                    }
                    continue
                }

                $parts = $target -split '#', 2
                $relTarget = $parts[0]
                $targetAnchor = ""
                if ($parts.Count -gt 1) {
                    $targetAnchor = $parts[1].ToLowerInvariant()
                }

                $resolvedTarget = Join-Path $mdDir $relTarget
                if (-not (Test-Path -LiteralPath $resolvedTarget)) {
                    Add-Finding -CheckName "InternalLinksAndAnchors" -Scope $ScopeName -Severity "Error" -FilePath $rel -Line $ln -Message "Broken relative link '$target'."
                }
                elseif ($targetAnchor -and (Test-Path -LiteralPath $resolvedTarget -PathType Leaf) -and ([System.IO.Path]::GetExtension($resolvedTarget).ToLowerInvariant() -eq ".md")) {
                    $targetLines = Get-Content -LiteralPath $resolvedTarget -Encoding UTF8
                    $targetHeadings = Get-MarkdownHeadings -Lines $targetLines
                    if (-not $targetHeadings.Contains($targetAnchor)) {
                        Add-Finding -CheckName "InternalLinksAndAnchors" -Scope $ScopeName -Severity "Error" -FilePath $rel -Line $ln -Message "Broken cross-file anchor '$target'."
                    }
                }
            }
        }
    }
}

try {
    Test-ScopeHygieneAndSyntax -RootPath $RepoPath -ScopeName "main-repo"

    if ($WikiPath) {
        Test-ScopeHygieneAndSyntax -RootPath $WikiPath -ScopeName "wiki-repo"
    }
    elseif (-not $wikiExplicit) {
        Write-Verbose "Companion wiki directory not found; running main-repo checks only."
    }

    # 8. Module & Wiki 1:1 Synchronization
    $softwareSlugs = @("yasb", "komorebi", "nilesoft-shell", "powershell", "chromium-browsers", "firefox-browsers", "spicetify", "windhawk", "vscode", "thide")
    $cliSlugs = @("oh-my-posh", "fastfetch", "cava", "yazi")

    $readmePath = Join-Path $RepoPath "README.md"
    $readmeRaw = ""
    if (Test-Path -LiteralPath $readmePath -PathType Leaf) {
        $readmeRaw = Get-Content -LiteralPath $readmePath -Raw -Encoding UTF8
    }
    else {
        Add-Finding -CheckName "ModuleAndWikiSync" -Scope "main-repo" -Severity "Error" -FilePath "README.md" -Line 0 -Message "Missing root README.md."
    }

    foreach ($slug in $softwareSlugs) {
        $modReadme = Join-Path $RepoPath "configs\software\$slug\README.md"
        if (-not (Test-Path -LiteralPath $modReadme -PathType Leaf)) {
            Add-Finding -CheckName "ModuleAndWikiSync" -Scope "main-repo" -Severity "Error" -FilePath "configs/software/$slug/README.md" -Line 0 -Message "Missing software module README for '$slug'."
        }
        if ($readmeRaw -and ($readmeRaw -notmatch "configs/software/$slug/README\.md")) {
            Add-Finding -CheckName "ModuleAndWikiSync" -Scope "main-repo" -Severity "Error" -FilePath "README.md" -Line 0 -Message "README.md missing module reference for '$slug'."
        }
    }

    foreach ($slug in $cliSlugs) {
        $modReadme = Join-Path $RepoPath "configs\cli\$slug\README.md"
        if (-not (Test-Path -LiteralPath $modReadme -PathType Leaf)) {
            Add-Finding -CheckName "ModuleAndWikiSync" -Scope "main-repo" -Severity "Error" -FilePath "configs/cli/$slug/README.md" -Line 0 -Message "Missing CLI module README for '$slug'."
        }
        if ($readmeRaw -and ($readmeRaw -notmatch "configs/cli/$slug/README\.md")) {
            Add-Finding -CheckName "ModuleAndWikiSync" -Scope "main-repo" -Severity "Error" -FilePath "README.md" -Line 0 -Message "README.md missing CLI module reference for '$slug'."
        }
    }

    if ($WikiPath) {
        $requiredWikiFiles = @(
            "Home.md", "_Sidebar.md", "Getting-Started.md", "Customization.md",
            "Wallpapers.md", "Software.md", "Command-line-Tools.md", "Other-Tools.md",
            "What-to-contribute.md", "Contributing.md"
        )
        foreach ($wf in $requiredWikiFiles) {
            $wfPath = Join-Path $WikiPath $wf
            if (-not (Test-Path -LiteralPath $wfPath -PathType Leaf)) {
                Add-Finding -CheckName "ModuleAndWikiSync" -Scope "wiki-repo" -Severity "Error" -FilePath $wf -Line 0 -Message "Required wiki page '$wf' is missing."
            }
        }

        $wikiSoftwarePath = Join-Path $WikiPath "Software.md"
        if (Test-Path -LiteralPath $wikiSoftwarePath -PathType Leaf) {
            $wsRaw = Get-Content -LiteralPath $wikiSoftwarePath -Raw -Encoding UTF8
            foreach ($slug in $softwareSlugs) {
                if ($wsRaw -notmatch "configs/software/$slug") {
                    Add-Finding -CheckName "ModuleAndWikiSync" -Scope "cross-repo" -Severity "Error" -FilePath "Software.md" -Line 0 -Message "Wiki Software.md missing entry for '$slug'."
                }
            }
        }

        $wikiCliPath = Join-Path $WikiPath "Command-line-Tools.md"
        if (Test-Path -LiteralPath $wikiCliPath -PathType Leaf) {
            $wcRaw = Get-Content -LiteralPath $wikiCliPath -Raw -Encoding UTF8
            foreach ($slug in $cliSlugs) {
                if ($wcRaw -notmatch "configs/cli/$slug") {
                    Add-Finding -CheckName "ModuleAndWikiSync" -Scope "cross-repo" -Severity "Error" -FilePath "Command-line-Tools.md" -Line 0 -Message "Wiki Command-line-Tools.md missing entry for '$slug'."
                }
            }
        }

        $wikiLinkSources = @(
            @{ Path = $readmePath; Scope = "main-repo"; Label = "README.md" },
            @{ Path = (Join-Path $WikiPath "Home.md"); Scope = "wiki-repo"; Label = "Home.md" },
            @{ Path = (Join-Path $WikiPath "_Sidebar.md"); Scope = "wiki-repo"; Label = "_Sidebar.md" }
        )
        foreach ($src in $wikiLinkSources) {
            if (Test-Path -LiteralPath $src.Path -PathType Leaf) {
                $srcLines = Get-Content -LiteralPath $src.Path -Encoding UTF8
                $sln = 0
                foreach ($sl in $srcLines) {
                    $sln++
                    $wikiMatches = [regex]::Matches($sl, 'https://github\.com/ThayLoser/wallpapers-rice/wiki/([A-Za-z0-9\-_]+)')
                    foreach ($wm in $wikiMatches) {
                        $wikiSlug = $wm.Groups[1].Value
                        $wikiTargetFile = Join-Path $WikiPath "$wikiSlug.md"
                        if (-not (Test-Path -LiteralPath $wikiTargetFile -PathType Leaf)) {
                            Add-Finding -CheckName "ModuleAndWikiSync" -Scope $src.Scope -Severity "Error" -FilePath $src.Label -Line $sln -Message "Wiki URL references missing page '$wikiSlug.md'."
                        }
                    }
                }
            }
        }
    }

    $errors = @($findings | Where-Object { $_.Severity -eq "Error" })
    $passed = ($errors.Count -eq 0)

    if ($Json) {
        $report = [PSCustomObject]@{
            Passed       = $passed
            ErrorCount   = $errors.Count
            RepoPath     = $RepoPath
            WikiPath     = $WikiPath
            Findings     = $findings
        }
        $report | ConvertTo-Json -Depth 10
    }
    else {
        if ($passed) {
            Write-Output "[OK] All deterministic repository quality checks passed (0 errors)."
        }
        else {
            foreach ($f in $errors) {
                $loc = if ($f.Line -gt 0) { "$($f.FilePath):$($f.Line)" } else { $f.FilePath }
                Write-Output "[FAIL] [$($f.CheckName)] ($($f.Scope)) $loc - $($f.Message)"
            }
            Write-Output "[FAIL] Repository quality check failed with $($errors.Count) error(s)."
        }
    }

    if ($passed) {
        exit 0
    }
    exit 1
}
catch {
    Write-Output "[FAIL] Unexpected validator error: $_"
    exit 1
}
