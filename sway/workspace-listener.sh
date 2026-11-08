#!/bin/sh

for pid in $(pgrep -f "workspace-listener.sh" 2>/dev/null); do
    [ "$pid" != "$$" ] && kill "$pid" 2>/dev/null
done
sleep 0.1

swaymsg -m -t subscribe '[ "workspace" ]' | while read -r line ; do
    # Only react to actual focus changes (not init/empty/urgent)
    change=$(echo "$line" | jq -r '.change')
    [ "$change" != "focus" ] && continue

    workspace=$(echo "$line" | jq -r '.current.num')
    nezumi_client -o $workspace
    #echo "workspace: $workspace" >> /tmp/it-worked
    #case "$workspace" in
    #    1) swaymsg output "*" scale 1.5 ;;
    #    2) swaymsg output "*" scale 1.5 ;;
    #    *) swaymsg output "*" scale 1 ;;
    #esac
done
