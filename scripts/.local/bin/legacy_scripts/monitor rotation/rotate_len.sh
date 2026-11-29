#!/bin/bash

# Configuración
MONITOR="HDMI-A-1"

# Obtener la rotación actual
current=$(swaymsg -t get_outputs | jq -r ".[] | select(.name==\"$MONITOR\") | .transform")

pkill swaybg

if [ "$current" == "normal" ]; then
    # Cambiar a 90 grados y wallpaper vertical
    swaymsg output $MONITOR transform 90 pos 3120 0
    swaybg -o DP-1 -i /home/alx/.config/sway/wlp/gardenm.webp -m fill &
    swaybg -o DP-2 -i /home/alx/.config/sway/wlp/gardenl.webp -m fill &
    swaybg -o HDMI-A-1 -i /home/alx/.config/sway/wlp/gardenr.webp -m fill &
else
    # Cambiar a 0 grados (normal) y wallpaper horizontal
    swaymsg output $MONITOR transform normal pos 3120 360
    swaybg -o DP-1 -i /home/alx/.config/sway/wlp/housem.webp -m fill &
    swaybg -o DP-2 -i /home/alx/.config/sway/wlp/housel.webp -m fill &
    swaybg -o HDMI-A-1 -i /home/alx/.config/sway/wlp/houser.webp -m fill &


fi
