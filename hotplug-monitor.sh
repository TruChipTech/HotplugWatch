#!/bin/sh
# HotplugWatch - hotplug handler script
# Simple kernel hotplug handler script for /proc/sys/kernel/hotplug.
# It logs the event only to a log file.

LOGFILE=/tmp/hotplug-monitor.log
EVENT_TIME=$(date -u '+%Y-%m-%d %H:%M:%S UTC')

# Serialize writes so concurrent hotplug invocations do not interleave lines.
if command -v flock >/dev/null 2>&1; then
  exec 200>>"$LOGFILE" || exit 1
  flock -x 200
  printf 'HOTPLUG EVENT: %s\n' "$EVENT_TIME" >&200
  printf 'COMMAND: %s\n' "$0 $*" >&200
  printf 'ARGUMENTS: %s\n' "$*" >&200
  printf '%s\n' '--- environment ---' >&200
  env | sort >&200
  printf '%s\n' '--- end hotplug event ---' >&200
  flock -u 200
else
  # If flock is not available, append the block in one shell invocation.
  {
    printf 'HOTPLUG EVENT: %s\n' "$EVENT_TIME"
    printf 'COMMAND: %s\n' "$0 $*"
    printf 'ARGUMENTS: %s\n' "$*"
    printf '%s\n' '--- environment ---'
    env | sort
    printf '%s\n' '--- end hotplug event ---'
  } >> "$LOGFILE"
fi

exit 0
