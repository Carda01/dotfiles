sketchybar --add event spotify_update "com.spotify.client.PlaybackStateChanged" \
           --add item spotify right \
           --set spotify script="$PLUGIN_DIR/spotify.sh" \
                         icon= \
			 icon.color=$MOCHA_SAPPHIRE \
                         updates=on \
           --subscribe spotify spotify_update 
