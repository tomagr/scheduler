#!/usr/bin/env bash
# config.sh — User-editable configuration for work-nudge

NOTIFICATION_TITLE="📅 Work Nudge"
NOTIFICATION_MESSAGE="Time to check in."

# Days of the week to send notifications (0=Sun, 1=Mon, ..., 6=Sat)
WORK_DAYS=(1 2 3 4 5)

# Notification times as "HH MM" pairs (24h format)
NOTIFY_TIMES=(
  "10 00"
  "11 00"
  "12 00"
  "15 00"
  "16 00"
  "17 00"
)
