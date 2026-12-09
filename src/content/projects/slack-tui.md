---
name: slack
repo: vmeyet/slack-tui
tagline: Slack in your terminal, as yourself. A full TUI plus scriptable commands, in one Rust binary.
accent: '#ae3ec9'
install: brew install vmeyet/tap/slack
features:
  - 'Three panes: channels, messages, thread.'
  - Messages, edits, deletions and reactions arrive live.
  - 'An inbox of unread DMs, mentions and thread replies: mark read, snooze or reply in place.'
  - A firehose of every conversation as one live wall.
  - Fuzzy jump to a channel, a person or a followed thread with ctrl-k.
  - Every command takes --json, for scripts and agents.
  - Messages are written in Markdown and sent as Block Kit rich text.
  - Logs in with your browser session and keeps it in the macOS keychain.
order: 2
---

## Quick start

```sh
slack login acme    # opens acme.slack.com in your browser; log in there, done
slack               # the TUI
slack send '#general' "Deploy **v2.3** is out"
slack messages '#general' -n 50 --since 2d
```

slack is unofficial: it logs in with your browser session, not a Slack app.
Check that your workspace rules allow this before you use it.
It runs on macOS only for now.
