# Ocean preview

Preview uses an isolated, whitelist-enabled backup copy at /srv/soroterros-ocean. The live world and existing LOD cache are separate. Existing coastal water is predominantly at Y=62. The added deep ocean uses a Vanilla 26.4.1 flat template with no structures, water ending at Y=62 and air above. The 8192-block playable border and Overworld generator are unchanged.

make-ocean.py requires a full, flat, unpopulated water template produced by the same Minecraft version. Stop the preview before writing regions. Pilot writes two west-side regions outside the authored square. Full extent 8 writes a 4096-block water ring outside the 16-by-16 authored region square. Always target the preview copy. The script replaces exterior region files inside its target area and leaves the authored regions alone.

For the pilot, check water at Y=62 and air at Y=63 on the new side, then generate a 32-chunk DH radius around X=0 Z=4096. Preview the west seam with existing fog preferences. Preserve the live world when staging or promoting. A live merge should copy only verified exterior regions and regenerate or invalidate exterior LOD data. Do not replace live player data with an old preview snapshot.

The west pilot passed its 32-chunk LOD job with no deserialization failures. Both tested shore sections had water at Y=62. Full preview build stages behind the live Soroterros LOD job and uses its own cache. Local TCP 25576 can be forwarded over SSH to the preview's loopback port. Test with the same client pack and a separate server-list label. Use a spectator viewpoint around X=80 Y=145 Z=4096 looking west.

## Live promotion

promote.sh stages the verified 768 exterior region files, refuses to overwrite populated exterior regions, takes a backup, then adds them to the stopped live world. It leaves player data, the authored region square and existing LOD cache intact. It widens the DH generation bounds to 728 chunks, keeping the 8192-block playable border and the existing client cache key. The background 728-chunk build can take several hours. Check elosia logs for progress and rerun the pregen command after interruption to reuse the cache.
