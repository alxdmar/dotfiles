#!/bin/bash

# Configuración
MONITOR="DP-2"

# Obtener la rotación actual
current=$(swaymsg -t get_outputs | jq -r ".[] | select(.name==\"$MONITOR\") | .transform")

pkill swaybg

if [ "$current" == "normal" ]; then
    # Cambiar a 90 grados y wallpaper vertical
    swaymsg output $MONITOR transform 270 pos 0 50
    swaymsg output DP-1 pos 1200 360
    swaymsg output HDMI-A-1 transform 90 pos 3120 0
    swaybg -o DP-1 -i /home/alx/.config/sway/wlp/gardenm.webp -m fill &
    swaybg -o DP-2 -i /home/alx/.config/sway/wlp/gardenl.webp -m fill &
    swaybg -o HDMI-A-1 -i /home/alx/.config/sway/wlp/gardenr.webp -m fill &
else
    # Cambiar a 0 grados (normal) y wallpaper horizontal
    swaymsg output $MONITOR transform normal pos 0 0
    swaymsg output DP-1 pos 1920 0
    swaymsg output HDMI-A-1 transform normal pos 3840 60
    swaybg -o DP-1 -i /home/alx/.config/sway/wlp/aishotm.webp -m fill &
    swaybg -o DP-2 -i /home/alx/.config/sway/wlp/aishotl.webp -m fill &
    swaybg -o HDMI-A-1 -i /home/alx/.config/sway/wlp/aishotr.webp -m fill &


fi
