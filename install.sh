#!/bin/bash

#is stow installed

if ! command -v stow >/dev/null 2>&1; then
  echo "Error: 'stow' no está instalado." >&2
  exit 1
fi

##create carpetas
mkdir -p \
  "$HOME/.config/alacritty" \
  "$HOME/.config/fastfetch" \
  "$HOME/.config/nvim" \
  "$HOME/.config/ranger" \
  "$HOME/.config/sway" \
  "$HOME/.config/waybar" \
  "$HOME/.config/wofi" \
  "$HOME/.local/share/fonts" \
  "$HOME/.local/bin"

stow alacrity fastfetch nvim ranger sway waybar wofi fonts scripts

sudo stow keyd -t /
