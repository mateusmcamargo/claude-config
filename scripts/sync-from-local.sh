#!/usr/bin/env bash
# Copies the current ~/.claude configuration back to this repository (Linux and macOS).
# Usage: ./scripts/sync-from-local.sh
set -euo pipefail
CLAUDE_HOME="${CLAUDE_HOME:-$HOME/.claude}"
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [ -f "$CLAUDE_HOME/statusline.sh" ]; then
  cp "$CLAUDE_HOME/statusline.sh" "$ROOT/statusline/statusline.sh"
  echo "[sync] statusline.sh copied"
fi

# Global instructions: only the files this repository already tracks
for DST in "$ROOT"/instructions/*.md; do
  SRC="$CLAUDE_HOME/$(basename "$DST")"
  if [ -f "$SRC" ]; then
    cp "$SRC" "$DST"
    echo "[sync] $(basename "$DST") copied"
  fi
done

if [ -f "$CLAUDE_HOME/settings.json" ]; then
  # printf drops the trailing newline that jq writes
  printf '%s' "$(jq '{autoUpdatesChannel, theme, permissions, attribution, model, enabledPlugins, extraKnownMarketplaces, feedbackDrafts} | with_entries(select(.value != null))' \
    "$CLAUDE_HOME/settings.json")" > "$ROOT/settings/settings.base.json"
  echo "[sync] settings.base.json updated (keys: autoUpdatesChannel, theme, permissions, attribution, model, enabledPlugins, extraKnownMarketplaces, feedbackDrafts)"
  # hooks call Linux scripts: kept apart from the settings shared with Windows
  if [ "$(uname -s)" = Linux ] && jq -e '.hooks' "$CLAUDE_HOME/settings.json" >/dev/null; then
    printf '%s' "$(jq '{hooks}' "$CLAUDE_HOME/settings.json")" > "$ROOT/settings/settings.linux.json"
    echo "[sync] settings.linux.json updated (key: hooks)"
  fi
fi

# Custom themes: only the files this repository already tracks
for DST in "$ROOT"/themes/*.json; do
  SRC="$CLAUDE_HOME/themes/$(basename "$DST")"
  if [ -f "$SRC" ]; then
    cp "$SRC" "$DST"
    echo "[sync] theme $(basename "$DST") copied"
fi
done
echo '[sync] Review the result with "git diff" before committing.'