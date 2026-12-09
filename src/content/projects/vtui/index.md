---
name: vtui
repo: vmeyet/vtui
tagline: 'Terminal UI building blocks shared by my TUIs: theme, input box, palette, help overlay and the terminal itself.'
problem: Stop rebuilding the same input box, palette and help overlay in every TUI.
features:
  - title: Terminal
    text: The terminal itself and its background.
  - title: Theme
  - title: Input box
  - title: Fuzzy matching
    text: With completion.
  - title: Palette
    keys: [ctrl-k]
  - title: Help overlay
    keys: ['?']
  - title: Clicks
    text: Double and triple.
  - title: Clipboard
  - title: Editor
    text: The user's own, for long text.
  - title: Usage counts
    text: Opt-in.
  - title: Update command
    text: The app's own.
order: 8
---

vtui is a Rust library built on ratatui.
It knows nothing of the app that uses it.
