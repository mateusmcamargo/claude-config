# Troubleshooting

## PowerShell blocks the script

Typical message: "running scripts is disabled on this system".

Run the script ignoring the policy only for this call:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\setup.ps1
```

## `jq` not found (Linux and macOS)

Install `jq` with `sudo apt install jq` or `brew install jq` and run the setup again.

## The status line does not appear

1. Run `scripts/doctor` and check the `statusLine configured` item.
2. Check that the path in `statusLine.command` inside `~/.claude/settings.json` exists.
3. Restart Claude Code.
4. Run the manual test described in [statusline.md](statusline.md) to identify script errors.

## Accented characters or icons appear incorrectly

Use a terminal with UTF-8 encoding and a font that contains the symbols used (bars and emojis). On Windows, Windows Terminal is recommended.

## Invalid `settings.json`

The setup creates a backup copy before changing the file. To restore it:

```powershell
Copy-Item "$HOME\.claude\settings.json.bak-<date and time>" "$HOME\.claude\settings.json" -Force
```

## Testing without changing the real configuration

Set `CLAUDE_HOME` to a temporary directory and use the simulation:

```powershell
$env:CLAUDE_HOME = "$env:TEMP\claude-test"
.\scripts\setup.ps1 -DryRun
```