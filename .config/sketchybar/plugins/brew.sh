#!/bin/bash

COUNT="$(brew outdated 2>/dev/null | wc -l | tr -d ' ')"

if [ "$COUNT" -gt 0 ]; then
  sketchybar --set "$NAME" label="$COUNT" icon.color=0xffff9e64
else
  sketchybar --set "$NAME" label="0" icon.color=0xff565f89
fi
