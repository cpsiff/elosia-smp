# Operations and acceptance tests

## Staging

* Get the Java archive directly from [Zetry](https://www.planetminecraft.com/project/elosia-5k-survival-world-1-21-5-java-amp-bedrock-custom-caves-custom-structures-free-download/). Record revision, SHA-256 and usage terms. Keep a pristine offline copy. Inspect level.dat version, datapacks, spawn and actual region extents before loading. Never downgrade a save. Revise the pack if the download requires a newer version.
* On a disposable copy check resources, passive spawns, villagers, trade and breeding, spawners and structure-specific mob behavior. Test Eyes from multiple directions, compare /locate structure minecraft:stronghold and follow actual throws. Fill the portal, enter the End, test dragon, gateway, islands, cities and return. Confirm fortress, blaze and bastion access. Document failures privately. Do not promise vanilla behavior until verified.
* Verify map center (advertised spawn 2560,2560) and shoreline. The published 5120 square and surrounding ocean need inspection. Set border inside the ocean after checking portals in all dimensions, Nether travel and outer End access. Avoid cutting off structures. Reset to pristine data after tests.

## Host and service

Check [OVH US](https://us.ovhcloud.com/vps/) VPS-3 monthly without commitment, US East availability and latency from all three homes. Prefer 12 GB / 6 vCPU / 100 GB NVMe if near $15. Shared vCPU speed is untested. No annual contract. Obtain owner's approval before billing or EULA acceptance.

Use supported Ubuntu LTS, Java 21, non-root service account, Fabric server 1.21.5 loader 0.20.1. Install only index files marked server required, checking SHA-512. No Iris or Sodium on server. Copy example properties after reviewing. Verify elosia/level.dat exists. Use systemd restart on failure, 6 GB heap initially, leave native and filesystem headroom. Restrict SSH to administrators. Allow Minecraft TCP 25565 and UDP 24454 only if voice enabled and configured on that port. No public remote console. Add Java names via console.

Schedule nightly consistent backups off-host with seven daily and four weekly restore points. Include dimensions, whitelist, configs, service definitions and hashes. Stop cleanly or use a verified save and snapshot procedure. Keep disposable caches separate. Restore to isolated staging before launch. Monitor free disk, memory, restarts and tick times. Target 20 TPS with p95 below 50 ms under five separated players. Investigate sustained slow ticks before upgrading.

## Terrain and client cache

1. Existing Elosia chunks contain the actual custom terrain. Check for missing regions first. Do not run a generic terrain generator over this world. Use matching DH 3.5.0 on both sides. Capture generated config defaults and commit sanitized changes after testing.
2. On staging use /help dh and autocomplete to check current syntax and radius shape. [DH reference](https://gitlab.com/distant-horizons-team/distant-horizons/-/wikis/1-user-guide/1-frequently-asked-questions/5-server-owners/Server-Owners). Enable distant generation on both sides, prefer existing chunks only if available. Pilot /dh pregen start minecraft:overworld 2560 2560 32 only after confirming coordinates. Check distant terrain against the actual map and watch CPU, disk and outbound network.
3. Increase coverage offline. A 5120 square spans 320 chunks per side, half-width 160, corner distance about 227 chunks. If circular, use overlapping bounded passes or existing-only mode to avoid generating outside the map. Verify all corners, measure cache size and restart to verify persistence.
4. For each player use the same saved hostname, port and instance. Enable DH, start at 128 chunks, join one at a time and let terrain stream. Raise to 192 or 256 if stable. Visit representative viewpoints on staging for full coverage. Quit cleanly, reopen, compare distant landmarks and transfer volume. Confirm later builds update. Server pregen alone does not preload a client.
5. Optional offline seed experiment only with permission to redistribute terrain. Use a fresh reference client connected to the final server identity. After clean shutdown isolate only the relevant client DH database files. Never copy a live database or assume server SQLite is interchangeable. Store privately outside Git with hash, world revision, dimension, server identity and DH version. On another clean instance join once, quit, back up its cache, replace only matching cache files, rejoin and verify persistence and updates. Revert on failure. Default to streaming until this passes. Invalidate on world replacement.

## Validated Elosia revision and deployment

Java archive from [Zetry's mirror](https://www.mediafire.com/file_premium/586ysuroc24bytw/Elosia_Java.zip/file), SHA-256 8D98398DA2121902FB20A77A5F1D39F174C672A58CFC6D3C28FB35C91965A8C9. Keep private. Creator asks for no reuploads. Avoid distributing map-derived caches without permission. Use server streaming by default.

1. Run Stage-Server.ps1 with a new destination outside Git under PowerShell 7. This downloads Fabric server launcher 2.0.1 and checks the five server mods. Extract Map & Info/Elosia into the destination as elosia, omitting playerdata, stats, advancements and session.lock. Keep the original ZIP. The initial missing Axiom pack warning did not prevent startup.
2. On a matching archive only, copy eye/elosia-eyes.jar to mods and eye/elosia-portals.txt to config. Both are server-only. From repository root, Node 22+ can regenerate the private coordinate file using node audit.mjs "<extracted world>" "<new file>". Compare with the checked-in file. Coordinates are spoilers. Remove both files when changing maps. The mod redirects Overworld stronghold-only searches to the closest ring by horizontal distance. It does not register structure boundaries or grant advancements. With missing or unreadable coordinates it falls back to vanilla. Check logs and test after every upgrade.
3. For a source rebuild, use eye/Build.ps1 with -Server pointing to an initialized Fabric 0.20.1 server folder without the custom jar, -Java pointing to Java 21 and -Compiler pointing to Maven Central org.eclipse.jdt:ecj:3.42.0 jar. The build uses Fabric intermediary names.
4. Run from the staging directory with Java 21 and java -Xmx6G -jar fabric.jar nogui after reviewing properties and EULA. Use loopback for staging including voice chat. Before full pregen, change chunkGeneratorMode in generated config/DistantHorizons.toml from FEATURES to PRE_EXISTING_ONLY while stopped and verify coverage on restart. Do not upload test player data or use the disposable world as production.

### Local results

147 region files, 148494 stored chunks, no registered stronghold starts. All three rings passed live block checks for 12 correctly oriented frames each. The spawn Eye tag lookup changed from 4097 to 417 blocks. Three test origins returned the expected distinct destinations. Nether and End stronghold searches returned nothing. Fortress and End city lookups worked. The 32 chunk radius pilot completed in 28 seconds with a 18247680 byte Overworld database after shutdown. Verify actual throws, portal activation, dragon, advancements, client streaming, cache reuse and multiplayer performance separately. No production host yet.

