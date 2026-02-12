#!/usr/bin/env bash
set -euo pipefail

HOOKS_DIR="$HOME/.claude/hooks"
SETTINGS="$HOME/.claude/settings.json"

echo "Claude Code Notify — Uninstaller"
echo ""

# Remove hook scripts
rm -f "$HOOKS_DIR/on-notification.sh" "$HOOKS_DIR/on-stop.sh"
echo "  Hooks removed from $HOOKS_DIR"

# Remove hooks from settings.json
if [ -f "$SETTINGS" ] && command -v jq &>/dev/null; then
  UPDATED=$(cat "$SETTINGS" | jq 'del(.hooks.Notification) | del(.hooks.Stop) | if .hooks == {} then del(.hooks) else . end')
  echo "$UPDATED" > "$SETTINGS"
  echo "  Settings cleaned at $SETTINGS"
fi

echo ""
echo "Done! Restart Claude Code for changes to take effect."
