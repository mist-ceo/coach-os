#!/bin/bash
# Records a screen region and renders a GIF that zooms into a hotspot, for "click here" steps.
#
#   bash make-gif.sh <out-name> <seconds> <x,y,w,h> [zoom-x,zoom-y]
#
#   out-name     e.g. 04-code-tab  (writes ../images/04-code-tab.gif)
#   seconds      how long to record. 6 to 10 is plenty for one click
#   x,y,w,h      the screen region to record, in points from the top left
#   zoom-x,zoom-y  optional: the point to zoom into, relative to the region.
#                  Omit for a plain GIF with no zoom.
#
# Recording starts 3 seconds after you run it, so you have time to get your
# hands to the trackpad. Do the action slowly. Pause on the thing you click.
set -e
NAME="$1"; SECS="${2:-8}"; REGION="$3"; ZOOM="$4"
[ -z "$NAME" ] && { echo "usage: make-gif.sh <name> <seconds> <x,y,w,h> [zx,zy]"; exit 1; }
OUT="$(cd "$(dirname "$0")/.." && pwd)/images"
TMP=$(mktemp -d)
mkdir -p "$OUT"

echo "Recording in 3..."; sleep 1; echo "2..."; sleep 1; echo "1..."; sleep 1; echo "GO, $SECS seconds"
if [ -n "$REGION" ]; then
  screencapture -v -V"$SECS" -R"$REGION" "$TMP/raw.mov"
else
  screencapture -v -V"$SECS" "$TMP/raw.mov"
fi

FPS=12
W=$(ffprobe -v error -select_streams v:0 -show_entries stream=width  -of csv=p=0 "$TMP/raw.mov")
H=$(ffprobe -v error -select_streams v:0 -show_entries stream=height -of csv=p=0 "$TMP/raw.mov")
OW=1100; OH=$(( OW * H / W )); OH=$(( OH - OH % 2 ))

if [ -n "$ZOOM" ]; then
  ZX=${ZOOM%,*}; ZY=${ZOOM#*,}
  # hold wide for 1.2s, ease into the hotspot at 1.8x over 1.2s, stay there
  Z="min(1.8,1+0.8*clip((in_time-1.2)/1.2,0,1))"
  VF="fps=${FPS},scale=${OW}:${OH}:flags=lanczos,zoompan=z='${Z}':x='(${ZX}*${OW}/${W})-(iw/zoom/2)':y='(${ZY}*${OH}/${H})-(ih/zoom/2)':d=1:fps=${FPS}:s=${OW}x${OH}"
else
  VF="fps=${FPS},scale=${OW}:${OH}:flags=lanczos"
fi

ffmpeg -v error -i "$TMP/raw.mov" \
  -vf "${VF},split[a][b];[a]palettegen=max_colors=128[p];[b][p]paletteuse=dither=bayer:bayer_scale=3" \
  -loop 0 "$OUT/$NAME.gif" -y

rm -rf "$TMP"
SIZE=$(du -h "$OUT/$NAME.gif" | cut -f1)
echo "wrote images/$NAME.gif  ($SIZE)"
[ "${SIZE%M}" != "$SIZE" ] && [ "${SIZE%.*}" -ge 8 ] 2>/dev/null && echo "  over 8MB, GitHub will be slow. Re-record shorter or drop FPS to 8."
exit 0
