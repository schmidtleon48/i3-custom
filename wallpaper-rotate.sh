#!/bin/bash

# Path to your walls repo clone
WALLS_DIR="$HOME/Pictures/walls"

# Folders to include
FOLDERS=("mountain")

# Collect all image files from those folders (assuming jpg/png)
FILES=()
for folder in "${FOLDERS[@]}"; do
  while IFS= read -r -d '' file; do
    FILES+=("$file")
  done < <(find "$WALLS_DIR/$folder" -type f \( -iname "*.jpg" -o -iname "*.png" \) -print0)
done

# Pick a random wallpaper
RANDOM_WALLPAPER="${FILES[RANDOM % ${#FILES[@]}]}"

# Set wallpaper with feh (fill mode)
feh --bg-scale "$RANDOM_WALLPAPER"

