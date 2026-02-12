#!/usr/bin/env bash
set -euo pipefail

HOOKS_DIR="$HOME/.claude/hooks"
SETTINGS="$HOME/.claude/settings.json"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "Claude Code Notify — Installer"
echo ""

# Check dependencies
if ! command -v jq &>/dev/null; then
  echo "Error: jq is required. Install it with: brew install jq"
  exit 1
fi

if [[ "$(uname)" != "Darwin" ]]; then
  echo "Error: This tool only works on macOS (uses osascript for notifications)."
  exit 1
fi

# Create hooks directory
mkdir -p "$HOOKS_DIR"

# Copy hook scripts
cp "$SCRIPT_DIR/hooks/on-notification.sh" "$HOOKS_DIR/on-notification.sh"
cp "$SCRIPT_DIR/hooks/on-stop.sh" "$HOOKS_DIR/on-stop.sh"
chmod +x "$HOOKS_DIR/on-notification.sh" "$HOOKS_DIR/on-stop.sh"

echo "  Hooks installed to $HOOKS_DIR"

# Update settings.json
if [ -f "$SETTINGS" ]; then
  # Merge hooks into existing settings
  EXISTING=$(cat "$SETTINGS")
else
  EXISTING='{}'
fi

UPDATED=$(echo "$EXISTING" | jq --arg notif "$HOOKS_DIR/on-notification.sh" --arg stop "$HOOKS_DIR/on-stop.sh" '
  .hooks.Notification = [
    {
      matcher: "permission_prompt",
      hooks: [
        {
          type: "command",
          command: $notif,
          async: true,
          timeout: 10
        }
      ]
    }
  ] |
  .hooks.Stop = [
    {
      hooks: [
        {
          type: "command",
          command: $stop,
          async: true,
          timeout: 5
        }
      ]
    }
  ]
')

echo "$UPDATED" > "$SETTINGS"
echo "  Settings updated at $SETTINGS"

echo ""
echo "Done! You'll now get notifications when:"
echo "  Glass sound  — Claude needs your approval"
echo "  Blow sound   — Claude finished a task"
echo ""
echo "Restart Claude Code for changes to take effect."
