#!/bin/bash
set -euo pipefail
cd /srv/soroterros
test ! -e elosia
test "$(stat -c %s /root/soroterros-download.zip)" = 1340194480
sha256sum /root/soroterros-download.zip
python3 - <<'PY'
from pathlib import PurePosixPath
from zipfile import ZipFile
from collections import Counter
import shutil
with ZipFile('/root/soroterros-download.zip') as archive:
    all_entries = archive.infolist()
    roots = [PurePosixPath(e.filename).parent for e in all_entries
             if PurePosixPath(e.filename).name == 'level.dat'
             and '.mcmeddon' not in PurePosixPath(e.filename).parts]
    if len(roots) != 1:
        raise SystemExit(f'Expected one save, found {roots}')
    root = roots[0]
    from pathlib import Path
    counts = Counter()
    for entry in all_entries:
        original = PurePosixPath(entry.filename)
        if root not in original.parents or entry.is_dir():
            continue
        p = original.relative_to(root)
        if '..' in p.parts or p.is_absolute():
            raise SystemExit('Unsafe archive path')
        if p.parts[0] in ('.mcmeddon','playerdata','advancements','stats') or p.name == 'session.lock':
            continue
        dest=Path('incoming') / p
        dest.parent.mkdir(parents=True,exist_ok=True)
        with archive.open(entry) as content, dest.open('xb') as output:
            shutil.copyfileobj(content,output)
        counts[p.parts[0]]+=1
    print(root,counts)
PY
test -s incoming/level.dat
test -d incoming/region || test -d incoming/dimensions/minecraft/overworld/region
install -d incoming/datapacks
if test -d /srv/elosia/elosia/datapacks/graloterion-rail-recipes; then
 cp -a /srv/elosia/elosia/datapacks/graloterion-rail-recipes incoming/datapacks/
fi
chown -R elosia:elosia incoming
mv incoming elosia
systemctl start soroterros-stage
