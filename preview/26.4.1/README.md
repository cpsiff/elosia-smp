# 26.4.1 evaluation only

Production remains on 1.21.5. Do not use the preview with the current server. A new Prism instance with Java 25 is required. Fabric 0.20.1 and all seven downloads are pinned in modrinth.index.json. All hashes checked. Simple Voice Chat is a beta. Iris and Sodium were downloaded but no graphical client was launched.

Local server on loopback with Java 25, Fabric, Fabric API, Lithium, FerriteCore, Voice Chat, DH 3.5.0 and the updated server-only Elosia Eyes 2.0.0. Never use this jar on 1.21.5. Reuse the existing eye/elosia-portals.txt only with matching Elosia terrain. Build script takes the same arguments as the original with a 26.4.1 server, Java 25 and ECJ 3.46.0.

## Findings

On a disposable copy of the original download, all three Eye-tag queries selected the expected distinct targets. All 36 frames still faced correctly. Nether fortress and End city located successfully. No actual player throws, dragon fight or client rendering tested. An ordinary launch migrates the folder layout but left legacy chunk data that DH could not parse. Do not rely on first load alone.

Before any production upgrade, stop after coordinating downtime and save an independent complete backup of the original server, player data, world, configs and pinned runtime. Test on a separate copy of the latest save first. Keep ports isolated. Inspect level.dat for obsolete Axiom editor rules. clean-axiom.mjs takes the original file and a new output path, accepts only the four exact legacy tags seen on the original save and refuses overwrite. Use on a disposable pre-upgrade copy only. Check gamerules before and after. Old editor pack warnings remained but were nonfatal.

Use Java 25 with the correct mods and a fresh DH database, PRE_EXISTING_ONLY and --forceUpgrade on the first offline start. Test the entire world before promotion. The 4096-chunk subset used four spawn regions, r.4.4 through r.5.5. Retest the 32-chunk DH pilot, actual client connection, voice, whitelist, inventory, portals, world border, cache streaming and backup scripts. Verify save-all flush log wording and new dimension paths. Rebuild full LODs only after passing. Roll back by restoring the old directory and runtime together. Never downgrade an upgraded save.

The pristine map scan found copper ore, packed ice and calcite but no sulfur, cinnabar, ice cave or ice crystal identifiers. For natural generation consider a finite expansion past the surrounding ocean after testing terrain transitions and locating each biome. Otherwise retain the existing border. Never point Elosia Eyes at a different map without replacing its coordinates.

## Clean pilot and expansion option

After removing the four obsolete Axiom rules, the second 4096-chunk force-upgrade trial completed with no logged errors. The DH 32-chunk job completed without deserialization warnings. Spawn targeting still passed, keep_inventory was false. Tests ran on the original Elosia seed, not live player data.

On that clean sample, generated new chunks beyond the west ocean. Scanning saved region data there confirmed exact poplar_log, ice_crystal, sulfur and cinnabar identifiers. A proposed 9216 square centered at X 1024 Z 2560 spans X -3584 through 5631, Z -2048 through 7167. This preserves the existing playable area. Verify the transition and all three resource sites against a full converted copy before moving the border. Expand the DH generation bounds and adjust generation mode or pregenerate the new vanilla chunks before rebuilding. Keep the border unchanged until the owner chooses. An alternative is to keep the original square and supply missing items on request.
