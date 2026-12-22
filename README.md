# claude-config

Personal [Claude Code](https://claude.com/claude-code) configuration, ready to be restored on any machine with a single command.

## Quick installation

Prerequisites: Claude Code and `git` installed (see [docs/new-machine.md](docs/new-machine.md)).

**Windows (PowerShell):**

```powershell
iex ((irm https://raw.githubusercontent.com/mateusmcamargo/claude-config/main/scripts/setup.ps1).TrimStart([char]0xFEFF))
```

**Linux and macOS:**

```bash
curl -fsSL https://raw.githubusercontent.com/mateusmcamargo/claude-config/main/scripts/setup.sh | bash
```

**By cloning the repository:**

```bash
git clone https://github.com/mateusmcamargo/claude-config.git
cd claude-config
./scripts/setup.sh        # Linux and macOS
.\scripts\setup.ps1       # Windows
```

### Simulation without changes

To list the actions without running them, use the simulation parameter:

```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/mateusmcamargo/claude-config/main/scripts/setup.ps1).TrimStart([char]0xFEFF))) -DryRun
```

```bash
curl -fsSL https://raw.githubusercontent.com/mateusmcamargo/claude-config/main/scripts/setup.sh | bash -s -- --dry-run
```

## Installed items

| Item | Destination | Description |
|---|---|---|
| Settings | `~/.claude/settings.json` | Theme `custom:archangel`, update channel `latest`, permission mode `plan`, model `sonnet`, enabled plugins and plugin repositories |
| Theme | `~/.claude/themes/archangel.json` | Custom theme based on `dark-ansi` |
| Notifications (Linux only) | `~/.claude/settings.json` | Hooks that run `~/.config/claude-notify/notify.sh`, merged only when the script (from the `arch-config` repository) is installed |
| Status line | `~/.claude/statusline.ps1` or `statusline.sh` | Three lines with usage limits, repository and branch, model, context, tokens and session time (see [docs/statusline.md](docs/statusline.md)) |
| Global instructions | `~/.claude/CLAUDE.md` and `~/.claude/keybindings.md` | Code preferences (comments in English, 4-space indentation, no newline at the end of the file) and the list of shortcuts in use (see [docs/instructions.md](docs/instructions.md)) |
| MCP server (per project) | the project's `.mcp.json` | Playwright (`@playwright/mcp`) with the Chromium browser, from `settings/playwright.mcp.json`. Requires Node.js and the browser installation (see [docs/new-machine.md](docs/new-machine.md)) |

The Windows command removes the byte order mark (BOM) from the script. The script file keeps the BOM so that PowerShell 5.1 reads it as UTF-8.

The installation script merges the settings into the existing `settings.json`: the repository's keys prevail and the others are preserved. A backup copy is created before any change. Running it repeatedly is safe.

## Structure

```
settings/      base settings, Linux hooks and MCP servers in JSON
themes/        custom Claude Code themes
instructions/  global instructions (CLAUDE.md) and shortcuts in use
statusline/    status line for Windows and Linux/macOS
scripts/       setup, sync-from-local and doctor
docs/          documentation and troubleshooting
```

## Scripts

| Script | Function |
|---|---|
| `setup` | Applies the configuration to the current machine |
| `doctor` | Checks the prerequisites and whether the configuration is applied |
| `sync-from-local` | Copies the changes made in `~/.claude` back to the repository |

## Maintenance

After changing the Claude Code configuration, run `sync-from-local`, review the `git diff` and record the change in a commit.

## Unversioned items

Credentials (`.credentials.json`), history, sessions and projects are never versioned. The synchronized skills belong to the account and do not need to be in the repository.

## Documentation

- [Preparing a new machine](docs/new-machine.md)
- [Settings](docs/settings.md)
- [Status line](docs/statusline.md)
- [Global instructions](docs/instructions.md)
- [Troubleshooting](docs/troubleshooting.md)