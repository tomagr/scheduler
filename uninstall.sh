#!/usr/bin/env bash
# uninstall.sh — Remove all work-nudge launchd jobs

AGENTS_DIR="$HOME/Library/LaunchAgents"

for plist in "$AGENTS_DIR"/com.work-nudge.*.plist; do
  [ -f "$plist" ] || continue
  label="$(basename "$plist" .plist)"
  launchctl bootout "gui/$(id -u)/$label" 2>/dev/null
  rm "$plist"
  echo "Removed $label"
done

echo "work-nudge uninstalled."
