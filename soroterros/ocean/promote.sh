#!/bin/bash
set -euo pipefail
live=/srv/elosia/elosia/dimensions/minecraft/overworld/region
preview=/srv/soroterros-ocean/elosia/dimensions/minecraft/overworld/region
stage=$(mktemp -d /srv/elosia/ocean-import.XXXXXXXX)
systemctl stop soroterros-ocean
python3 - "$live" "$preview" "$stage" <<'PY'
from pathlib import Path
import shutil,sys
live,preview,stage=map(Path,sys.argv[1:])
targets=[(x,z) for x in range(-8,24) for z in range(-8,24)
         if not (0<=x<16 and 0<=z<16)]
for x,z in targets:
    name=f'r.{x}.{z}.mca'
    src=preview/name
    if not src.is_file() or src.stat().st_size<=8192:
        raise SystemExit(f'Missing ocean region: {name}')
    existing=live/name
    if existing.exists():
        with existing.open('rb') as file:
            header=file.read(4096)
        if any(header):
            raise SystemExit(f'Live exterior region contains chunks: {name}')
    shutil.copyfile(src,stage/name)
print(f'Prepared {len(targets)} exterior regions')
PY
chown elosia:elosia "$stage"/*.mca
chmod 640 "$stage"/*.mca
systemctl start elosia-backup
systemctl stop elosia
for file in "$stage"/*.mca; do mv -f -- "$file" "$live/${file##*/}"; done
rmdir "$stage"
sed -i 's/^[[:space:]]*generationMaxChunkRadius = .*/        generationMaxChunkRadius = 728/' /srv/elosia/config/DistantHorizons.toml
systemctl start elosia
cd /srv/elosia
for i in {1..75}; do
 if grep -q 'Done (' logs/latest.log && ss -ltn 'sport = :25565' | grep -q 25565; then
  grep 'Done (' logs/latest.log | tail -1
  timeout 5 bash -c 'printf "%s\n" "worldborder get" "dh pregen start minecraft:overworld 4096 4096 728" >/run/elosia/console'
  sleep 3
  tail -8 logs/latest.log
  exit 0
 fi
 sleep 2
done
exit 1
