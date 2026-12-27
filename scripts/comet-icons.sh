#!/bin/sh
# Rebuilds the release PNG and ICO icons from firefox.svg.
# Needs rsvg-convert (librsvg2-bin) and ImageMagick.
set -eu
cd "$(dirname "$0")/../browser/branding/mb-release"
for s in 16 22 24 32 48 64 128 256; do rsvg-convert -w $s -h $s firefox.svg -o default$s.png; done
rsvg-convert -w 70 -h 70 firefox.svg -o VisualElements_70.png
rsvg-convert -w 150 -h 150 firefox.svg -o VisualElements_150.png
for f in firefox newtab newwindow pbmode; do
  convert default16.png default32.png default48.png default64.png default256.png $f.ico
done
