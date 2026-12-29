---
name: slack
repo: vmeyet/slack-tui
tagline: Slack in your terminal, as yourself. A full TUI plus scriptable commands, in one Rust binary.
problem: Read and answer Slack without leaving the terminal.
install: brew install vmeyet/tap/slack
features:
  - title: Panes
    text: Channels, messages and thread, side by side.
  - title: Live
    text: Messages, edits, deletions and reactions arrive as they happen.
  - title: Inbox
    text: Unread DMs, mentions and thread replies in one list.
    keys: [i]
  - title: Firehose
    text: Every conversation as one live wall.
    keys: [f]
  - title: Jump
    text: Fuzzy jump to a channel, a person or a followed thread.
    keys: [ctrl-k]
  - title: Command line
    text: Join, message, react, snooze or change theme, with tab completion.
    keys: [':']
  - title: Editor
    text: Write a long message in $EDITOR.
    keys: [ctrl-e]
  - title: Triage
    text: 'Opt-in: ranks your inbox and finds the follow-ups you promised. It sends message text to TypeSafe.'
    keys: [p]
  - title: Scripts
    text: Every command takes --json, for scripts and agents.
  - title: Markdown
    text: Messages are written in Markdown and sent as Block Kit rich text.
  - title: Login
    text: Your browser session, kept in the macOS keychain.
steps:
  items:
    - title: Log in
      text: Opens acme.slack.com in your browser. Log in there, done.
      code: slack login acme
    - title: Open the TUI
      text: Move with j and k, open a channel or a thread with enter.
      code: slack
    - title: Clear the inbox
      text: Mark read, snooze or reply in place.
      keys: [i, →, ←, r]
    - title: Script it
      text: The same binary posts and reads from a script.
      code: |
        slack send '#general' "Deploy **v2.3** is out"
        slack messages '#general' -n 50 --since 2d
order: 2
---

slack is unofficial: it logs in with your browser session, not a Slack app.
Check that your workspace rules allow this before you use it.
It runs on macOS only for now.
