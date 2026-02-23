#!/usr/bin/env bash
# uninstall.sh — Remove all work-nudge launchd jobs

AGENTS_DIR="$HOME/Library/LaunchAgents"

for plist in "$AGENTS_DIR"/com.work-nudge.*.plist; do
  [ -f "$plist" ] || continue
  launchctl unload "$plist"
  rm "$plist"
  echo "Removed $(basename "$plist")"
done

echo "work-nudge uninstalled."
