#!/bin/bash
source "$CONFIG_DIR/colors.sh"

# Ask AeroSpace for the current state, so startup and every event behave the same
focused=$(aerospace list-workspaces --focused)
[ -z "$focused" ] && exit 0
windows=$(aerospace list-windows --all --format '%{workspace}|%{app-name}' | sort -u)

args=()
for sid in $(seq 1 10); do
  icons=""
  while IFS='|' read -r ws app; do
    [ "$ws" = "$sid" ] && icons+=" $("$CONFIG_DIR/plugins/icon_map_fn.sh" "$app")"
  done <<< "$windows"

  if [ -n "$icons" ]; then
    drawing=on; label="$icons"; label_color=$MOCHA_PEACH
  else
    drawing=off; label="—"; label_color=$MOCHA_LAVENDER
  fi

  if [ "$sid" = "$focused" ]; then
    drawing=on; accent=$MOCHA_PEACH; icon_color=$MOCHA_PEACH; distance=1
  else
    accent=$MOCHA_GREEN; icon_color=$MOCHA_LAVENDER; distance=3
  fi

  args+=(--set space.$sid drawing=$drawing label="$label" label.color=$label_color
         icon.color=$icon_color background.border_color=$accent
         background.shadow.color=$accent background.shadow.distance=$distance)
done

sketchybar --animate tanh 10 "${args[@]}"
