#!/bin/sh
# A wmenu-based power menu for Wayland
options="shutdown\nreboot\nlogout"

# -i makes it case-insensitive, -p adds a prompt
chosen=$(echo -e $options | wmenu -n '#D79921'  -N '#282828' -s '#1d2021' -S '#689d68' -f 'ComicShanns Mono Nerd Font 12' -p "Power:" -i)

case "$chosen" in
    "shutdown") systemctl poweroff ;;
    "reboot") systemctl reboot ;;
    "logout") swaymsg exit ;;
esac
