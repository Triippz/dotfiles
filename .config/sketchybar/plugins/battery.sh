#!/bin/bash

PERCENTAGE="$(pmset -g batt | grep -Eo "\d+%" | head -1)"
CHARGING="$(pmset -g batt | grep 'AC Power')"

if [ -n "$CHARGING" ]; then
  ICON="󰂄"
  COLOR=0xff9ece6a  # green
else
  PCT="${PERCENTAGE%\%}"
  if [ "$PCT" -ge 80 ]; then
    ICON="󰁹"
    COLOR=0xff9ece6a  # green
  elif [ "$PCT" -ge 60 ]; then
    ICON="󰂀"
    COLOR=0xffc0caf5  # white
  elif [ "$PCT" -ge 40 ]; then
    ICON="󰁾"
    COLOR=0xffe0af68  # yellow
  elif [ "$PCT" -ge 20 ]; then
    ICON="󰁻"
    COLOR=0xffff9e64  # orange
  else
    ICON="󰁺"
    COLOR=0xfff7768e  # red
  fi
fi

sketchybar --set "$NAME" icon="$ICON" icon.color="$COLOR" label="$PERCENTAGE"
