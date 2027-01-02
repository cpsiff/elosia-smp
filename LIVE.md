# Live server operations

Soroterros SMP is on CloudFanatic Chicago, Ubuntu 24.04, with Java Edition 26.4.1, Fabric, Java 25 and a 5 GB heap. The owner manages billing. Players join 130.51.23.69 on the default Java TCP port 25565. Voice uses UDP 24454. Player setup is in [docs/JOIN.md](docs/JOIN.md). A new admin computer needs its own SSH key. Follow [DESKTOP.md](DESKTOP.md).

## Routine administration

From the repo, run ./Admin.ps1 for status or ./Admin.ps1 'list' for a read-only console check. Pass -Key for a different device. Run node status.mjs to verify the public Minecraft handshake without SSH. Use whitelist add only for owner-approved Java usernames. Do not publish the whitelist or game logs.

Production uses /srv/elosia, /run/elosia/console and elosia.service. The Minecraft process runs as elosia. Check systemctl status elosia, journalctl -u elosia and /srv/elosia/logs/latest.log for startup and runtime issues. Before a restart, check for active players and run dh pregen status.

## Vanilla chunk distances

The server is configured for a 16-chunk view distance and an 8-chunk simulation distance. With view 16 and simulation 10, a four-player sample averaged 71.3 ms per tick with a 50 ms target and the main server thread was at about 100% of one CPU. Simulation was returned to 8. Compare under similar player count and activity before changing view distance. Clients must set their own vanilla Render Distance to at least 16 to see the full server view. The existing pack starts at 12. Check tick times with players online and tune if sustained lag appears.

## Terrain and rollback

The live world is Soroterros, with the authored 8192-block square and a 4096-block ocean ring. DH uses CHUNKS_ONLY, PRE_EXISTING_ONLY, the soroterros-chunks-v1 key and a 728-chunk generation radius. The full ocean LOD build finished. The normal per-player transfer cap is 1500 KB/s. For an authorized temporary increase use dh config common.playerBandwidthLimit VALUE and schedule a reset to the previous value. No restart is needed.

The older Graloterion world, runtime and LOD cache are saved at /srv/graloterion-saved. Its service unit is /root/elosia-graloterion.service. Keep world data, server configuration and DH keys together for any switch. See [Soroterros deployment](soroterros/README.md) and [ocean notes](soroterros/ocean/README.md). Keep the purchased map ZIP private.

## Backups

The elosia-backup.timer runs daily at 10:15 UTC. To run one manually use systemctl start elosia-backup.service. Confirm Result=success and verify the newest timestamped directory under /var/backups/elosia contains elosia/level.dat. Check that automatic saving resumed in the game log. Local copies exclude DH SQLite caches and are retained for seven days. A restore should first be tested in an isolated directory and loopback-only instance. An independent off-site restore has yet to be verified.
