#!/usr/bin/env bash
# Installs the Claude Code configuration on this machine (Linux and macOS).
# Usage: ./scripts/setup.sh [--dry-run]
# Can also be run without cloning: curl -fsSL <url> | bash
set -euo pipefail

REPO="mateusmcamargo/claude-config"
CLAUDE_HOME="${CLAUDE_HOME:-$HOME/.claude}"
DRY_RUN=0
[ "${1:-}" = "--dry-run" ] && DRY_RUN=1

info() { echo "[setup] $*"; }
plan() { if [ "$DRY_RUN" = 1 ]; then echo "[simulation] $*"; else info "$*"; fi; }

if ! command -v jq >/dev/null 2>&1; then
  echo "Error: 'jq' is required. Install it with 'sudo apt install jq' or 'brew install jq'." >&2
  exit 1
fi

# Finds the repository root; when run through curl | bash, downloads a temporary copy
ROOT=""
if [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
  ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
fi
if [ -z "$ROOT" ] || [ ! -f "$ROOT/settings/settings.base.json" ]; then
  TMP="$(mktemp -d)"
  info "Downloading $REPO..."
  curl -fsSL "https://github.com/$REPO/archive/refs/heads/main.tar.gz" | tar -xz -C "$TMP" --strip-components=1
  ROOT="$TMP"
fi

for cmd in git claude; do
  command -v "$cmd" >/dev/null 2>&1 || echo "Warning: command '$cmd' not found in PATH. See docs/new-machine.md." >&2
done

SETTINGS="$CLAUDE_HOME/settings.json"
STATUS_DST="$CLAUDE_HOME/statusline.sh"

[ -d "$CLAUDE_HOME" ] || { plan "Creating $CLAUDE_HOME"; [ "$DRY_RUN" = 1 ] || mkdir -p "$CLAUDE_HOME"; }

CURRENT='{}'
if [ -f "$SETTINGS" ]; then
  CURRENT="$(cat "$SETTINGS")"
  [ -n "${CURRENT//[[:space:]]/}" ] || CURRENT='{}'
  BACKUP="$SETTINGS.bak-$(date +%Y%m%d-%H%M%S)"
  plan "Backup: $BACKUP"
  [ "$DRY_RUN" = 1 ] || cp "$SETTINGS" "$BACKUP"
fi

plan "Copying status line to $STATUS_DST"
if [ "$DRY_RUN" != 1 ]; then
  cp "$ROOT/statusline/statusline.sh" "$STATUS_DST"
  chmod +x "$STATUS_DST"
fi

# Global instructions (CLAUDE.md and the files it imports, such as keybindings.md)
STAMP="$(date +%Y%m%d-%H%M%S)"
for SRC in "$ROOT"/instructions/*.md; do
  DST="$CLAUDE_HOME/$(basename "$SRC")"
  if [ -f "$DST" ] && cmp -s "$SRC" "$DST"; then continue; fi
  if [ -f "$DST" ]; then
    plan "Backup: $DST.bak-$STAMP"
    [ "$DRY_RUN" = 1 ] || cp "$DST" "$DST.bak-$STAMP"
  fi
  plan "Copying instructions to $DST"
  [ "$DRY_RUN" = 1 ] || cp "$SRC" "$DST"
done

# Custom Claude Code themes
for SRC in "$ROOT"/themes/*.json; do
  plan "Copying theme to $CLAUDE_HOME/themes/$(basename "$SRC")"
  [ "$DRY_RUN" = 1 ] || { mkdir -p "$CLAUDE_HOME/themes"; cp "$SRC" "$CLAUDE_HOME/themes/"; }
done

MERGED="$(jq -n --argjson cur "$CURRENT" --slurpfile base "$ROOT/settings/settings.base.json" \
  --arg cmd "bash \"$STATUS_DST\"" \
  '$cur * $base[0] * {statusLine: {type: "command", command: $cmd, refreshInterval: 30}}')"

# Linux hooks, only where the notification script they call is installed (arch-config)
if [ "$(uname -s)" = Linux ] && [ -x "$HOME/.config/claude-notify/notify.sh" ]; then
  MERGED="$(jq -n --argjson cur "$MERGED" --slurpfile linux "$ROOT/settings/settings.linux.json" '$cur * $linux[0]')"
fi

plan "Writing $SETTINGS"
if [ "$DRY_RUN" = 1 ]; then
  echo "$MERGED"
else
  echo "$MERGED" > "$SETTINGS"
fi

# MCP servers (registered in ~/.claude.json by the 'claude mcp' command, not through settings.json)
for NAME in $(jq -r 'keys[]' "$ROOT/settings/mcp.json"); do
  if ! command -v claude >/dev/null 2>&1; then
    echo "Warning: MCP server '$NAME' not registered: 'claude' command missing." >&2
    continue
  fi
  BIN="$(jq -r --arg n "$NAME" '.[$n].command' "$ROOT/settings/mcp.json")"
  command -v "$BIN" >/dev/null 2>&1 || echo "Warning: MCP server '$NAME' requires '$BIN' in PATH. See docs/new-machine.md." >&2
  if claude mcp get "$NAME" >/dev/null 2>&1; then info "MCP server '$NAME' already registered"; continue; fi
  plan "Registering MCP server '$NAME'"
  [ "$DRY_RUN" = 1 ] || claude mcp add-json --scope user "$NAME" "$(jq -c --arg n "$NAME" '.[$n]' "$ROOT/settings/mcp.json")" >/dev/null
done

[ "$DRY_RUN" = 1 ] || info 'Done. Run "claude" to authenticate, if needed.'