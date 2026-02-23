# work-nudge

macOS desktop notification scheduler for working hours. Runs via `launchd` (no background process, no daemon to manage). Notifications are delivered natively through `osascript`.

## Stack

- **Scheduler**: `launchd` (built-in macOS job scheduler)
- **Trigger script**: Bash + `osascript`
- **Config**: Plain text / environment variables
- No dependencies. No Python, Node, or Homebrew required.

## How it works

A `launchd` plist fires a shell script at each configured time. The script checks if today is a configured workday and, if so, sends a native macOS notification.

## Default schedule

Mon–Fri at: `10:00`, `11:00`, `12:00`, `15:00`, `16:00`, `17:00`

---

## Project structure

```
work-nudge/
├── notify.sh              # Notification script
├── install.sh             # Registers all launchd jobs
├── uninstall.sh           # Removes all launchd jobs
└── config.sh              # Schedule configuration (edit this)
```

---

## Configuration

Edit `config.sh` before installing:

```bash
# config.sh

# Notification content
NOTIFICATION_TITLE="Work Nudge"
NOTIFICATION_MESSAGE="Time to check in."

# Working days (0=Sun, 1=Mon, ..., 6=Sat)
WORK_DAYS=(1 2 3 4 5)  # Mon–Fri

# Notification times (24h format, space-separated "HH MM" pairs)
NOTIFY_TIMES=(
  "10 00"
  "11 00"
  "12 00"
  "15 00"
  "16 00"
  "17 00"
)
```

---

## Installation

```bash
git clone https://github.com/yourorg/work-nudge.git
cd work-nudge
chmod +x install.sh uninstall.sh notify.sh
./install.sh
```

This registers one `launchd` job per configured time under `~/Library/LaunchAgents/`.

### Verify jobs are loaded

```bash
launchctl list | grep work-nudge
```

---

## Uninstall

```bash
./uninstall.sh
```

Removes all `com.work-nudge.*` plists from `~/Library/LaunchAgents/` and unloads them.

---

## Adjusting the schedule

1. Edit `config.sh` (times, days, message)
2. Re-run:

```bash
./uninstall.sh && ./install.sh
```

---

## Notification permissions

On first run, macOS will prompt for notification permission for `Script Editor` / `osascript`. Grant it under:

**System Settings → Notifications → Script Editor** → Allow notifications

If notifications don't appear, check this setting first.

---

## Manual test

```bash
./notify.sh
```

Fires the notification immediately regardless of time or day.

---

## Caveats

- `launchd` jobs only fire when the machine is awake. Missed jobs are **not** retried.
- If you need retry-on-wake behavior, add `StartOnMount` or use a wrapper that checks the last-fired timestamp.
- Times are in local system time. If you change time zones frequently, re-run `install.sh`.
- Jobs are per-user. They won't run if you're logged out.

---

## Example: adding a 9am notification

In `config.sh`:

```bash
NOTIFY_TIMES=(
  "09 00"   # <-- add this
  "10 00"
  "11 00"
  "12 00"
  "15 00"
  "16 00"
  "17 00"
)
```

Then: `./uninstall.sh && ./install.sh`

---

## Example: weekdays + Saturday

```bash
WORK_DAYS=(1 2 3 4 5 6)  # Mon–Sat
```
