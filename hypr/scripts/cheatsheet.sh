#!/bin/sh

set -eu

CHEATSHEET_ROOT="$HOME/.config/hypr"
LUA_BIN="$(command -v lua || command -v luajit)"

TITLE="Hyprland Cheatsheet"

TMP_FILE="$(mktemp)"
trap 'rm -f "$TMP_FILE"' EXIT

cd "$CHEATSHEET_ROOT"
"$LUA_BIN" scripts/cheatsheet.lua > "$TMP_FILE"

if command -v zenity >/dev/null 2>&1; then
    zenity --text-info \
        --title="$TITLE" \
        --width=980 \
        --height=780 \
        --font="Monospace 11" \
        --filename="$TMP_FILE"
    exit 0
fi

if command -v fuzzel >/dev/null 2>&1; then
    cd "$CHEATSHEET_ROOT"
    "$LUA_BIN" scripts/cheatsheet.lua | fuzzel --dmenu --prompt="Hyprland Cheatsheet " --width=90
    exit 0
fi

notify-send "$TITLE" "zenity or fuzzel was not found"