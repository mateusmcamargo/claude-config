#!/usr/bin/env bash
# Checks the prerequisites and whether the configuration is applied (Linux and macOS).
# Usage: ./scripts/doctor.sh
CLAUDE_HOME="${CLAUDE_HOME:-$HOME/.claude}"
missing=0

check() { # $1=condition (0 = ok) $2=name $3=hint
  if [ "$1" = 0 ]; then echo "[ok]    $2"; else echo "[missing] $2. $3"; missing=$((missing + 1)); fi
}
has() { command -v "$1" >/dev/null 2>&1; echo $?; }

check "$(has git)" 'git installed' 'Install git with the package manager.'
check "$(has jq)" 'jq installed' 'Install it with apt or brew.'
check "$(has claude)" 'claude installed' 'See docs/new-machine.md.'
check "$(has gh)" 'gh installed (optional)' 'Only needed to publish repositories.'

S="$CLAUDE_HOME/settings.json"
if [ -f "$S" ] && jq empty "$S" >/dev/null 2>&1; then v=0; else v=1; fi
check "$v" 'settings.json exists and is valid JSON' 'Run scripts/setup.sh.'
if [ "$v" = 0 ]; then
  check "$([ "$(jq -r .theme "$S")" = custom:archangel ]; echo $?)" 'archangel theme' 'Run scripts/setup.sh.'
  check "$([ "$(jq -r .permissions.defaultMode "$S")" = plan ]; echo $?)" 'plan permission mode' 'Run scripts/setup.sh.'
  check "$([ "$(jq -r '.statusLine.command // empty' "$S")" != '' ]; echo $?)" 'statusLine configured' 'Run scripts/setup.sh.'
fi
check "$([ -f "$CLAUDE_HOME/statusline.sh" ]; echo $?)" 'statusline.sh installed' 'Run scripts/setup.sh.'
check "$([ -f "$CLAUDE_HOME/CLAUDE.md" ]; echo $?)" 'global instructions (CLAUDE.md) installed' 'Run scripts/setup.sh.'

if [ "$missing" -gt 0 ]; then echo "$missing item(s) pending."; exit 1; fi
echo 'Configuration applied.'