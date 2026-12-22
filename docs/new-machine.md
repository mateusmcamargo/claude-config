# Preparing a new machine

This document describes the recommended sequence for configuring Claude Code on a new machine.

## 1. Install the prerequisites

| Item | Windows | Linux and macOS |
|---|---|---|
| Git | Git for Windows (includes Git Bash) | Package manager (`apt`, `brew`) |
| Claude Code | Official installer, according to the product documentation | Official installer, according to the product documentation |
| Node.js (includes `npx`) | Official installer or `winget install OpenJS.NodeJS.LTS` | Package manager (`apt`, `brew`) |
| jq | Not required | `sudo apt install jq` or `brew install jq` |
| GitHub CLI (optional) | `winget install GitHub.cli` | `apt` or `brew` |

## 2. Run the installation

Use the one-line command described in the [README](../README.md) or clone the repository and run the script for the operating system.

## 3. Install the Playwright browser

The `playwright` MCP server, enabled per project (see [settings.md](settings.md)), uses the Chromium distributed by Playwright. It is installed once per machine and does not require administrator privileges:

```bash
npx -y -p @playwright/mcp@latest playwright install chromium
```

The command uses the same Playwright version as the MCP server, which guarantees browser compatibility. On Linux distributions without official support, such as Arch Linux, Playwright shows a warning and installs the build made for Ubuntu, which works normally.

## 4. Authenticate

```bash
claude        # first run: account authentication
gh auth login # optional, for GitHub operations
```

## 5. Verify

```powershell
.\scripts\doctor.ps1
```

```bash
./scripts/doctor.sh
```

The result must show every item as `[ok]`. Items marked as `[missing]` include the corrective action.

## Notes

- The synchronized skills belong to the account and are restored after authentication.
- Credentials are not part of this repository and must be provided on each machine.