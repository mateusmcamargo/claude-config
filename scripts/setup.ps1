# Installs the Claude Code configuration on this machine (Windows PowerShell 5.1 or later).
# Usage: .\scripts\setup.ps1 [-DryRun]
# Can also be run without cloning: irm <url> | iex
param([switch]$DryRun)

$ErrorActionPreference = 'Stop'
$Repo = 'mateusmcamargo/claude-config'
$ClaudeHome = if ($env:CLAUDE_HOME) { $env:CLAUDE_HOME } else { Join-Path $HOME '.claude' }

function Info($m) { Write-Host "[setup] $m" }
function Plan($m) { if ($DryRun) { Write-Host "[simulation] $m" } else { Info $m } }

# Finds the repository root; when run through irm | iex, downloads a temporary copy
$root = $null
if ($PSScriptRoot) { $root = Split-Path $PSScriptRoot -Parent }
if (-not $root -or -not (Test-Path (Join-Path $root 'settings\settings.base.json'))) {
    $tmp = Join-Path ([IO.Path]::GetTempPath()) ("claude-config-" + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $tmp | Out-Null
    $zip = Join-Path $tmp 'repo.zip'
    Info "Downloading $Repo..."
    Invoke-WebRequest -UseBasicParsing "https://github.com/$Repo/archive/refs/heads/main.zip" -OutFile $zip
    Expand-Archive $zip -DestinationPath $tmp
    $root = Join-Path $tmp 'claude-config-main'
}

# Prerequisites (warnings only)
foreach ($cmd in 'git', 'claude') {
    if (-not (Get-Command $cmd -ErrorAction SilentlyContinue)) {
        Write-Warning "Command '$cmd' not found in PATH. See docs/new-machine.md."
    }
}

function Merge-Object($target, $source) {
    foreach ($p in $source.PSObject.Properties) {
        $cur = $target.PSObject.Properties[$p.Name]
        if ($cur -and $cur.Value -is [pscustomobject] -and $p.Value -is [pscustomobject]) {
            Merge-Object $cur.Value $p.Value
        } else {
            $target | Add-Member -NotePropertyName $p.Name -NotePropertyValue $p.Value -Force
        }
    }
}

$utf8 = New-Object System.Text.UTF8Encoding $false
$settingsPath = Join-Path $ClaudeHome 'settings.json'
$statusSrc = Join-Path $root 'statusline\statusline.ps1'
$statusDst = Join-Path $ClaudeHome 'statusline.ps1'

if (-not (Test-Path $ClaudeHome)) { Plan "Creating $ClaudeHome"; if (-not $DryRun) { New-Item -ItemType Directory -Path $ClaudeHome | Out-Null } }

# Global instructions (CLAUDE.md and the files it imports, such as keybindings.md)
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
foreach ($src in Get-ChildItem (Join-Path $root 'instructions') -Filter '*.md') {
    $dst = Join-Path $ClaudeHome $src.Name
    if ((Test-Path $dst) -and ((Get-FileHash $dst).Hash -eq (Get-FileHash $src.FullName).Hash)) { continue }
    if (Test-Path $dst) {
        Plan "Backup: $dst.bak-$stamp"
        if (-not $DryRun) { Copy-Item $dst "$dst.bak-$stamp" }
    }
    Plan "Copying instructions to $dst"
    if (-not $DryRun) { Copy-Item $src.FullName $dst -Force }
}

# Custom Claude Code themes
foreach ($src in Get-ChildItem (Join-Path $root 'themes') -Filter '*.json') {
    $themes = Join-Path $ClaudeHome 'themes'
    Plan "Copying theme to $(Join-Path $themes $src.Name)"
    if (-not $DryRun) {
        New-Item -ItemType Directory -Path $themes -Force | Out-Null
        Copy-Item $src.FullName $themes -Force
    }
}

# Current state of the settings
$current = New-Object psobject
if (Test-Path $settingsPath) {
    $raw = Get-Content $settingsPath -Raw
    if ($raw -and $raw.Trim()) { $current = $raw | ConvertFrom-Json }
    $backup = "$settingsPath.bak-" + (Get-Date -Format 'yyyyMMdd-HHmmss')
    Plan "Backup: $backup"
    if (-not $DryRun) { Copy-Item $settingsPath $backup }
}

Plan "Copying status line to $statusDst"
if (-not $DryRun) { Copy-Item $statusSrc $statusDst -Force }

$base = Get-Content (Join-Path $root 'settings\settings.base.json') -Raw | ConvertFrom-Json
Merge-Object $current $base
$cmd = 'powershell -NoProfile -ExecutionPolicy Bypass -File "' + ($statusDst -replace '\\', '/') + '"'
$status = [pscustomobject]@{ type = 'command'; command = $cmd }
$current | Add-Member -NotePropertyName statusLine -NotePropertyValue $status -Force

Plan "Writing $settingsPath"
if ($DryRun) {
    Write-Host ($current | ConvertTo-Json -Depth 10)
} else {
    [IO.File]::WriteAllText($settingsPath, ($current | ConvertTo-Json -Depth 10), $utf8)
}

# MCP servers (registered in ~/.claude.json by the 'claude mcp' command, not through settings.json)
$mcp = Get-Content (Join-Path $root 'settings\mcp.json') -Raw | ConvertFrom-Json
foreach ($s in $mcp.PSObject.Properties) {
    if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
        Write-Warning "MCP server '$($s.Name)' not registered: 'claude' command missing."
        continue
    }
    if (-not (Get-Command $s.Value.command -ErrorAction SilentlyContinue)) {
        Write-Warning "MCP server '$($s.Name)' requires '$($s.Value.command)' in PATH. See docs/new-machine.md."
    }
    cmd /c "claude mcp get $($s.Name) >nul 2>&1"
    if ($LASTEXITCODE -eq 0) { Info "MCP server '$($s.Name)' already registered"; continue }
    Plan "Registering MCP server '$($s.Name)'"
    if (-not $DryRun) {
        $json = $s.Value | ConvertTo-Json -Compress
        claude mcp add-json --scope user $s.Name ($json -replace '"', '\"') | Out-Null
    }
}

if (-not $DryRun) { Info 'Done. Run "claude" to authenticate, if needed.' }