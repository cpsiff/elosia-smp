#!/bin/bash
set -euo pipefail
cd /srv/soroterros
log=logs/latest.log
send(){ timeout 8 bash -c 'printf "%s\n" "$1" > /run/soroterros/console' _ "$1"; }
for ((i=0;i<1080;i++)); do
 if test -p /run/soroterros/console && grep -q 'Done (' "$log" 2>/dev/null; then break; fi
 sleep 5
done
test -p /run/soroterros/console
grep -q 'Done (' "$log"
grep -q 'elosia_eyes 2.0.0' "$log"
send 'worldborder center 4096 4096'
send 'worldborder set 8192'
send 'gamerule minecraft:players_sleeping_percentage 1'
send 'execute positioned 4096 100 4096 run locate structure #minecraft:eye_of_ender_located'
send 'dh pregen start minecraft:overworld 4096 4096 32'
for ((i=0;i<180;i++)); do
 if grep -q 'Pregen is complete' "$log"; then break; fi
 sleep 5
done
grep -q 'Pregen is complete' "$log"
grep -q 'nearest #minecraft:eye_of_ender_located' "$log"
if grep -E 'Unable to deserialize|couldn.t load or make chunk' "$log"; then exit 2; fi
send 'save-all flush'
send 'dh pregen start minecraft:overworld 4096 4096 384'
echo 'Full Soroterros pre-generation requested after passing the pilot.'
