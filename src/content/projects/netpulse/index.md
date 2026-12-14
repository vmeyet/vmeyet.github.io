---
name: NetPulse
repo: vmeyet/netpulse
tagline: Your internet speed and the health of the services you depend on, one click away in the macOS menu bar.
problem: Know in one click if it is your connection or the service that is down.
mediaAlt: 'The NetPulse dropdown: live download speed with peak and data used, and a list of services with green status dots.'
features:
  - title: Speed
    text: Open the dropdown and the test starts. Current Mbps, peak speed and data used, and the last reading stays in the menu bar.
  - title: Services
    text: A status dot for each. Comes with GitLab, Sentry, Claude, Slack and Google Cloud.
  - title: Status pages
    text: Add any by its URL. Detects Atlassian Statuspage, status.io, Instatus, Slack and Google Cloud.
  - title: Open
    text: Click a service to open its status page. Right-click to open the product site or remove it.
  - title: Limits
    text: A test stops after 15 seconds or 400 MB. When Cloudflare rate-limits you, NetPulse keeps the last reading and says when to retry.
  - title: Private
    text: No tracking, no analytics.
steps:
  title: Install
  items:
    - title: Download
      text: Get NetPulse-<version>.dmg from the releases on GitHub.
    - title: Drag
      text: Open it and drag NetPulse to Applications.
    - title: Allow
      text: The app is not notarized, so macOS blocks the first launch. Open System Settings, Privacy & Security, and click Open Anyway.
order: 5
---

Requires macOS 13 or newer.
Download it from the [releases](https://github.com/vmeyet/netpulse/releases).

Services live in `~/.config/netpulse/services.json`.
The app writes it when you add or remove a service, and you can edit it by hand.
