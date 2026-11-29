#!/bin/sh
# A wmenu-based power menu for Wayland
options="shutdown\nreboot\nsuspend\nlogout"

# -i makes it case-insensitive, -p adds a prompt
chosen=$(echo -e $options | wofi --dmenu -p "Power Managment option:" --lines 4 -i)

case "$chosen" in
    "shutdown") systemctl poweroff ;;
    "reboot") systemctl reboot ;;
    "suspend") systemctl suspend ;;
    "logout") swaymsg exit ;;
esac
