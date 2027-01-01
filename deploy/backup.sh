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
read -r log_inode offset < <(stat -c '%i %s' logs/latest.log)
save_confirmed(){
  local current_inode current_size first_byte
  read -r current_inode current_size < <(stat -c '%i %s' logs/latest.log) || return 1
  first_byte=1
  if [[ $current_inode == "$log_inode" && $current_size -ge $offset ]]; then
    first_byte=$((offset+1))
  fi
  tail -c "+$first_byte" logs/latest.log | grep -F 'Saved the game' >/dev/null
}
send save-off
send 'save-all flush'
for i in {1..90}; do
  if save_confirmed; then break; fi
  sleep 1
done
save_confirmed
rsync -a --exclude='*.sqlite*' --exclude=session.lock --exclude='*.log' elosia config mods server.properties whitelist.json ops.json banned-*.json fabric.jar "$dir/"
resume
trap - EXIT
test -s "$dir/elosia/level.dat"
mv "$dir" "$base/$stamp"
find "$base" -mindepth 1 -maxdepth 1 -type d -name '20??????T??????Z' -mtime +6 -exec rm -rf -- {} +
