#!/usr/bin/env bash
# install.sh — Register launchd jobs for work-nudge notifications

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/config.sh"

NOTIFY_PATH="$SCRIPT_DIR/notify.sh"
AGENTS_DIR="$HOME/Library/LaunchAgents"

mkdir -p "$AGENTS_DIR"

for time_entry in "${NOTIFY_TIMES[@]}"; do
  read -r hour minute <<< "$time_entry"
  label="com.work-nudge.${hour}${minute}"
  plist="$AGENTS_DIR/${label}.plist"

  # Build weekday entries for StartCalendarInterval array
  weekday_entries=""
  for day in "${WORK_DAYS[@]}"; do
    weekday_entries+="            <dict>
                <key>Weekday</key>
                <integer>${day}</integer>
                <key>Hour</key>
                <integer>${hour#0}</integer>
                <key>Minute</key>
                <integer>${minute#0}</integer>
            </dict>
"
  done

  cat > "$plist" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>${label}</string>
    <key>ProgramArguments</key>
    <array>
        <string>/bin/bash</string>
        <string>${NOTIFY_PATH}</string>
    </array>
    <key>StartCalendarInterval</key>
    <array>
${weekday_entries}    </array>
</dict>
</plist>
EOF

  # Remove existing job if already loaded, then load the new one
  launchctl bootout "gui/$(id -u)/$label" 2>/dev/null
  launchctl bootstrap "gui/$(id -u)" "$plist"
  echo "Loaded $label"
done

echo "work-nudge installed."
