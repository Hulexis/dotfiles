#!/usr/bin/env bash

start() {
	pgrep -x "$1" >/dev/null || "$@" &
}

start hyprpaper
# start ironbar
start waybar
start swaync
start hypridle
(sleep 2 && start tailscale systray)

# "$HOME/.config/hypr/scripts/random_wallpaper.sh" &
