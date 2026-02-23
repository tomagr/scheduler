# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

**work-nudge** — a macOS desktop notification scheduler for working hours. Pure shell scripts, zero dependencies. Uses `launchd` for scheduling and `osascript` for native macOS notifications.

## Key Commands

```bash
# Install (registers launchd jobs)
./install.sh

# Uninstall (removes launchd jobs)
./uninstall.sh

# Reconfigure (after editing config.sh)
./uninstall.sh && ./install.sh

# Manual test (fires notification immediately)
./notify.sh

# Verify jobs are loaded
launchctl list | grep work-nudge
```

## Architecture

- **config.sh** — User-editable configuration: notification content, working days (`WORK_DAYS` array, 0=Sun..6=Sat), and notification times (`NOTIFY_TIMES` array, "HH MM" pairs in 24h format).
- **notify.sh** — Checks if today is a configured workday and sends a macOS notification via `osascript`. Can be run directly for testing.
- **install.sh** — Reads `config.sh` and registers one `launchd` plist per notification time under `~/Library/LaunchAgents/` (named `com.work-nudge.*`).
- **uninstall.sh** — Unloads and removes all `com.work-nudge.*` plists from `~/Library/LaunchAgents/`.

No background processes or daemons — `launchd` handles all scheduling natively.

## Platform Constraints

- macOS only (depends on `launchd` and `osascript`)
- Jobs only fire when machine is awake (missed jobs are not retried)
- Times use local system time
- Requires notification permission for Script Editor in System Settings
