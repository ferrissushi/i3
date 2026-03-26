#!/bin/bash

img=/tmp/i3lock.png

# Take screenshot
magick import -window root $img

# Blur
magick $img -blur 0x8 $img

# Run i3lock-color (PATH will be fixed after you show me where it is)
i3lock \
    --image=$img \
    --inside-color=00000000 --ring-color=ffffffff \
    --line-color=00000000 --keyhl-color=d23c3dff --bshl-color=d23c3dff \
    --insidever-color=00000000 --insidewrong-color=00000000 \
    --ringver-color=00ff00ff --ringwrong-color=ff0000ff \
    --separator-color=00000000 \
    --time-color=ffffffff --time-font="JetBrains Mono" --time-size=48 \
    --date-color=ffffffff --date-font="JetBrains Mono" --date-size=20 \
    --clock --indicator --radius=160

rm $img
