#!/bin/sh

# Only run this logic if the event is a Spotify update or a forced refresh
if [ "$SENDER" = "spotify_update" ] || [ "$SENDER" = "forced" ]; then

  # Check if Spotify is running to prevent errors
  if ! pgrep -x "Spotify" > /dev/null; then
    sketchybar --set $NAME drawing=off
    exit 0
  fi

  STATE=$(osascript -e 'tell application "Spotify" to player state as string')

  if [ "$STATE" = "playing" ]; then
    TRACK="$(osascript -e 'tell application "Spotify" to get name of current track')"
    ARTIST="$(osascript -e 'tell application "Spotify" to get artist of current track')"
    
    # Combine Track and Artist
    MEDIA="${TRACK} - ${ARTIST}"

    # Optional: Truncate if longer than 30 characters
    if [ ${#MEDIA} -gt 30 ]; then
      MEDIA="${MEDIA:0:15}..."
    fi

    sketchybar --set $NAME label="$MEDIA" drawing=on
  else
    # Hide the item completely when paused or stopped
    sketchybar --set $NAME drawing=off
  fi
fi
