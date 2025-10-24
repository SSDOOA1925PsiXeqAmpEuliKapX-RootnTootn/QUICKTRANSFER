#!/usr/bin/zsh
# Launches Mullvad Browser to router URL, auto-enters creds, logs in, waits 2 min.
BROWSER_LAUNCH="/home/kali/software_tree/mullvad-browser/Browser/start-mullvad-browser"
SITE_URL="http://192.168.50.1"
# Launch browser to URL (opens in new window)
$BROWSER_LAUNCH --new-window $SITE_URL &
# Wait for page to load (set to 3 as preferred)
sleep 6
echo "Page loaded, focusing window"
# Focus the browser window (extra attempt for reliability)
xdotool search --onlyvisible --class "mullvad-browser" windowactivate --sync
sleep 1 # Extra delay to ensure focus
echo "Window focused, typing creds"
# Enter username, tab to password field, enter password, press Enter to submit
xdotool type "7Undertaker" # Use type for correct casing
sleep 0
xdotool key Tab # ONE TAB DAMN IT
sleep 0
xdotool type "PHOBIA_UNDOING_magnolia_encourag" # Type password
sleep 0
xdotool key Return
sleep 17
shutdown now
