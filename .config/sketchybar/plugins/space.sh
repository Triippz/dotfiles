#!/bin/bash

if [ "$SELECTED" = "true" ]; then
  sketchybar --set "$NAME" \
    icon.highlight=on \
    background.color=0xff3b4261
else
  sketchybar --set "$NAME" \
    icon.highlight=off \
    background.color=0x00000000
fi
