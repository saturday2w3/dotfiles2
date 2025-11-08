k#!/bin/bash
WALLPAPER_DIR="$HOME/Pictures/Wallpapers"
LAYOUT_FILE="$HOME/.config/wlogout/layouts/wallpapers.json"

mkdir -p "$(dirname "$LAYOUT_FILE")"

# Start array
echo "[" > "$LAYOUT_FILE"

first=true
for img in "$WALLPAPER_DIR"/*.{jpg,jpeg,png}; do
    [ -f "$img" ] || continue
    img_path=$(realpath "$img")
    base=$(basename "$img_path")

    action="swww img \"$img_path\" --transition-type any --transition-fps 60 --transition-duration 1"

    # Build JSON object safely
    json_obj=$(jq -n \
        --arg label "$base" \
        --arg action "$action" \
        --arg text "" \
        --arg keybind "" \
        --arg image "$img_path" \
        '{label: $label, action: $action, text: $text, keybind: $keybind, image: $image}')

    if [ "$first" = true ]; then
        first=false
    else
        echo "," >> "$LAYOUT_FILE"
    fi

    echo "$json_obj" >> "$LAYOUT_FILE"
done

# End array
echo "]" >> "$LAYOUT_FILE"

echo "✅ Generated wallpapers JSON layout at $LAYOUT_FILE"

