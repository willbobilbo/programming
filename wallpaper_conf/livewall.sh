#!/usr/bin/env bash

# Kill any existing instances
killall -q xwinwrap mpv
while pgrep -u $UID -x xwinwrap >/dev/null; do sleep 0.2; done

# Set your resolution and video path
RES="1920x1080"
VIDEO="/home/william/wallpaper/videoplayback.mp4"

xwinwrap -g "$RES" -ni -s -nf -b -un -ov -fdt -argb -- \
  mpv -wid %WID --loop --no-audio --no-osc --no-osd-bar \
  --really-quiet --hwdec=auto --panscan=1.0 "$VIDEO" &

xwinwrap -g 1920x1080+1920+0 -ni -s -nf -b -un -ov -fdt -argb -- \
  mpv -wid %WID --loop --no-audio --no-osc --no-osd-bar \
  --really-quiet --hwdec=auto --panscan=1.0 "$VIDEO" &

