#!/usr/bin/env bash
# Claude Code — Desktop notification when Claude finishes
# https://github.com/rubenmavarezb/claude-code-notify

PROJECT=$(basename "$PWD")
GIT_REMOTE=$(git -C "$PWD" remote get-url origin 2>/dev/null | sed 's/.*[:/]\([^/]*\/[^.]*\).*/\1/')
if [ -n "$GIT_REMOTE" ]; then
  PROJECT="$GIT_REMOTE"
fi

osascript -e "display notification \"$PROJECT — Task finished\" with title \"Claude Code\" subtitle \"Done\" sound name \"Blow\"" 2>/dev/null
