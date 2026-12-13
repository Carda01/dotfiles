#!/bin/bash
source "$CONFIG_DIR/colors.sh"

space=(
  background.corner_radius=9
  background.border_width=2
  background.drawing=on
  background.shadow.drawing=on
  background.shadow.angle=90
  icon.padding_left=20
  label.padding_right=20
  icon.y_offset=1
  icon.padding_right=5
  label.font="sketchybar-app-font:Regular:15.0"
  drawing=off
  label.color="$MOCHA_PEACH"
)

sketchybar --add event aerospace_workspace_change

# Always create all 10, in order, even if empty at startup
for sid in $(seq 1 10); do
  sketchybar --add item space.$sid left \
             --set space.$sid "${space[@]}" \
                   icon="$sid" \
                   click_script="aerospace workspace $sid"
done

# One hidden item redraws every workspace
sketchybar --add item spaces_updater left \
           --set spaces_updater drawing=off updates=on \
                 script="$CONFIG_DIR/plugins/aerospace.sh" \
           --subscribe spaces_updater aerospace_workspace_change space_windows_change front_app_switched
