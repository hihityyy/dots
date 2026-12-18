#!/bin/bash
pkill -9 noctalia
sleep 0.1
noctalia &
sleep 1
notify-send "Noctalia" "Noctalia successfully restarted"
