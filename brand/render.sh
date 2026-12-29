#!/bin/sh
# Refresh the source for Blood's ICNS encoder with librsvg and ImageMagick.
set -eu
cd "$(dirname "$0")"
tile=$(mktemp)
trap 'rm -f "$tile"' EXIT
rsvg-convert tile.svg -o "$tile"
rsvg-convert -w 724 meanwhile.svg | magick "$tile" - -gravity center -composite -strip PNG32:dock.png
