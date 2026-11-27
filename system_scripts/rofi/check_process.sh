#!/bin/bash

PIDS=`pgrep -f start.sh`

# if [ x$PIDS != x ]; then
if [[ -n "$PIDS" ]]; then
  # notify-send "found process $PIDS"
  pkill rofi
else
  # notify-send "not found process $PIDS"
  sh /home/cj/configfiles/system_scripts/rofi/start.sh
fi
