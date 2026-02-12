# Claude Code Notify

macOS desktop notifications for [Claude Code](https://claude.com/claude-code). Get notified when Claude needs your approval or finishes a task.

![macOS notification](https://img.shields.io/badge/macOS-notification-blue) ![Claude Code](https://img.shields.io/badge/Claude_Code-hooks-orange)

## What it does

| Event | Sound | Notification |
|-------|-------|--------------|
| Claude needs approval | Glass | "Waiting for approval — project/tool" |
| Claude finished | Blow | "Done — project" |

No more staring at the terminal waiting. Work on something else and let macOS tell you when Claude needs you.

## Install

```bash
git clone https://github.com/rubenmavarezb/claude-code-notify.git
cd claude-code-notify
bash install.sh
```

Then restart Claude Code.

### Requirements

- macOS (uses `osascript` for native notifications)
- [jq](https://jqlang.github.io/jq/) — `brew install jq`
- [Claude Code](https://claude.com/claude-code)

## Uninstall

```bash
bash uninstall.sh
```

## How it works

Uses [Claude Code hooks](https://docs.anthropic.com/en/docs/claude-code/hooks) — shell scripts that run on lifecycle events:

- **`Notification`** hook (matcher: `permission_prompt`) — fires when Claude shows a permission dialog
- **`Stop`** hook — fires when Claude finishes responding

The scripts are async and lightweight (~10 lines each). They detect the current project from the git remote and include it in the notification.

## Customization

### Change notification sounds

Edit the scripts in `~/.claude/hooks/`. Available sounds are listed in **System Settings → Sound → Sound Effects**, or check `/System/Library/Sounds/`.

Common choices: `Glass`, `Blow`, `Ping`, `Pop`, `Purr`, `Submarine`, `Hero`.

### Add more notification events

Claude Code supports these hook events: `Notification`, `Stop`, `PreToolUse`, `PostToolUse`, `SessionStart`, `SessionEnd`. See the [hooks documentation](https://docs.anthropic.com/en/docs/claude-code/hooks).

## Files

```
~/.claude/hooks/
├── on-notification.sh   # Permission prompt → Glass sound
└── on-stop.sh           # Task done → Blow sound

~/.claude/settings.json  # Hook configuration (auto-updated by installer)
```

## License

MIT
