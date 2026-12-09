---
name: NetPulse
repo: vmeyet/netpulse
tagline: Your internet speed and the health of the services you depend on, one click away in the macOS menu bar.
accent: '#2f9e44'
features:
  - 'Live download speed: current Mbps, peak speed and data used.'
  - A status dot for each service. Comes with GitLab, Sentry, Claude, Slack and Google Cloud.
  - Add any status page by its URL. Detects Atlassian Statuspage, status.io, Instatus, Slack and Google Cloud.
  - Click a service to open its status page.
  - No tracking, no analytics.
order: 5
---

## Install

Requires macOS 13 or newer.

1. Download `NetPulse-<version>.dmg` from the [releases](https://github.com/vmeyet/netpulse/releases).
2. Open it and drag NetPulse to Applications.
3. The app is not notarized, so macOS blocks the first launch. Open System Settings, Privacy & Security, and click Open Anyway.

## Configure

Services live in `~/.config/netpulse/services.json`.
The app writes it when you add or remove a service, and you can edit it by hand.
