#!/bin/bash
set -euo pipefail
cd /srv/soroterros-ocean
grep -q 'Pregen is complete' logs/latest.log
systemctl stop soroterros-ocean
python3 /root/make-ocean.py /srv/ocean-template/water/dimensions/minecraft/overworld/region elosia/dimensions/minecraft/overworld/region --extent 8
chown elosia:elosia elosia/dimensions/minecraft/overworld/region/*.mca
sed -i 's/^[[:space:]]*generationMaxChunkRadius = .*/        generationMaxChunkRadius = 728/' config/DistantHorizons.toml
systemctl start soroterros-ocean
for i in {1..60}; do
 if grep -q 'Done (' logs/latest.log && ss -ltn 'sport = :25576' | grep -q 25576; then break; fi
 sleep 2
done
grep -q 'Done (' logs/latest.log
for i in {1..180}; do
 if grep -q 'Pregen is complete' /srv/elosia/logs/latest.log; then break; fi
 sleep 10
done
grep -q 'Pregen is complete' /srv/elosia/logs/latest.log
timeout 8 bash -c 'echo "dh pregen start minecraft:overworld 4096 4096 728" >/run/soroterros-ocean/console'
sleep 3
grep 'Starting pregen' logs/latest.log | tail -1
