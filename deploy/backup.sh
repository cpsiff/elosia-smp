#!/bin/bash
set -euo pipefail
umask 077
cd /srv/elosia
systemctl is-active --quiet elosia.service
base=/var/backups/elosia
mkdir -p "$base"
exec 8>"$base/lock"
flock -n 8
stamp=$(date -u +%Y%m%dT%H%M%SZ)
dir=$(mktemp -d "$base/incomplete.XXXXXXXX")
send(){ timeout 5 bash -c 'echo "$1" >/run/elosia/console' _ "$1"; }
resume(){ send save-on; }
trap resume EXIT
offset=$(stat -c %s logs/latest.log)
send save-off
send 'save-all flush'
for i in {1..90}; do
  if tail -c "+$((offset+1))" logs/latest.log | grep -F 'Saved the game' >/dev/null; then break; fi
  sleep 1
done
tail -c "+$((offset+1))" logs/latest.log | grep -F 'Saved the game' >/dev/null
rsync -a --exclude='*.sqlite*' --exclude=session.lock --exclude='*.log' elosia config mods server.properties whitelist.json ops.json banned-*.json fabric.jar "$dir/"
resume
trap - EXIT
test -s "$dir/elosia/level.dat"
mv "$dir" "$base/$stamp"
find "$base" -mindepth 1 -maxdepth 1 -type d -name '20??????T??????Z' -mtime +6 -exec rm -rf -- {} +
