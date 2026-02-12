#!/usr/bin/env bash
# Claude Code — Desktop notification on permission prompt
# https://github.com/rubenmavarezb/claude-code-notify

INPUT=$(cat)

TOOL_NAME=$(echo "$INPUT" | jq -r '.tool_name // .toolName // empty' 2>/dev/null)

PROJECT=$(basename "$PWD")
GIT_REMOTE=$(git -C "$PWD" remote get-url origin 2>/dev/null | sed 's/.*[:/]\([^/]*\/[^.]*\).*/\1/')
if [ -n "$GIT_REMOTE" ]; then
  PROJECT="$GIT_REMOTE"
fi

NOTIF_BODY="$PROJECT"
if [ -n "$TOOL_NAME" ]; then
  NOTIF_BODY="$PROJECT — $TOOL_NAME"
fi

osascript -e "display notification \"$NOTIF_BODY\" with title \"Claude Code\" subtitle \"Waiting for approval\" sound name \"Glass\"" 2>/dev/null &
