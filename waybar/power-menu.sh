#!/bin/bash

# Power menu with icons
options="  lock\n  logout\n  suspend\n󰒲  hibernate\n  reboot\n  shutdown"

selected=$(echo -e "$options" | rofi -dmenu -p "power" -theme power -mesg "$(date '+%a %b %d  %H:%M')")

case $selected in
    *lock*) hyprlock ;;
    *logout*) hyprctl dispatch 'hl.dsp.exit()' ;;
    *suspend*) systemctl suspend ;;
    *hibernate*) systemctl hibernate ;;
    *reboot*) systemctl reboot ;;
    *shutdown*) systemctl poweroff ;;
esac
