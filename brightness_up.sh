#!/bin/bash
current=$(cat /sys/class/backlight/amdgpu_bl1/brightness)
max=$(cat /sys/class/backlight/amdgpu_bl1/max_brightness)
step=$(( max / 10 ))
new=$(( current + step ))
[ "$new" -gt "$max" ] && new=$max
echo "$new" | sudo tee /sys/class/backlight/amdgpu_bl1/brightness > /dev/null

