# Checks the prerequisites and whether the configuration is applied (Windows).
# Usage: .\scripts\doctor.ps1
$ClaudeHome = if ($env:CLAUDE_HOME) { $env:CLAUDE_HOME } else { Join-Path $HOME '.claude' }
$missing = 0

function Check($ok, $name, $hint) {
    if ($ok) { Write-Host "[ok]    $name" }
    else { Write-Host "[missing] $name. $hint"; $script:missing++ }
}

Check ([bool](Get-Command git -ErrorAction SilentlyContinue)) 'git installed' 'Install Git for Windows.'
Check ([bool](Get-Command claude -ErrorAction SilentlyContinue)) 'claude installed' 'See docs/new-machine.md.'
Check ([bool](Get-Command gh -ErrorAction SilentlyContinue)) 'gh installed (optional)' 'Only needed to publish repositories.'

$settings = Join-Path $ClaudeHome 'settings.json'
$cfg = $null
if (Test-Path $settings) { try { $cfg = Get-Content $settings -Raw | ConvertFrom-Json } catch { } }
Check ($null -ne $cfg) 'settings.json exists and is valid JSON' 'Run scripts\setup.ps1.'
if ($cfg) {
    Check ($cfg.theme -eq 'custom:archangel') 'archangel theme' 'Run scripts\setup.ps1.'
    Check ($cfg.permissions.defaultMode -eq 'plan') 'plan permission mode' 'Run scripts\setup.ps1.'
    Check ($null -ne $cfg.statusLine) 'statusLine configured' 'Run scripts\setup.ps1.'
}
Check (Test-Path (Join-Path $ClaudeHome 'statusline.ps1')) 'statusline.ps1 installed' 'Run scripts\setup.ps1.'
Check (Test-Path (Join-Path $ClaudeHome 'CLAUDE.md')) 'global instructions (CLAUDE.md) installed' 'Run scripts\setup.ps1.'

if ($missing -gt 0) { Write-Host "$missing item(s) pending."; exit 1 }
Write-Host 'Configuration applied.'