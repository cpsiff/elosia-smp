# Soroterros staging

Creator McMeddon. Keep the purchased archive private. Source Java ZIP SHA-256 0235FE296BC4B77975CD0061CA8973FAB1C9180EF07F3794FFF12D0FE0105DA8. Archive inspection found 262144 chunks, 35 complete End portal rings, no registered stronghold starts and spawn at 4096 4096. Directory eye contains portal spoilers and the 26.4.1 server-only fix. The matching pack for clients is still Graloterion 1.1.0.

Production Graloterion remains in /srv/elosia. Soroterros stages separately in /srv/soroterros on loopback TCP 25576 and UDP 24456 with a separate Distant Horizons level key, soroterros-chunks-v1. Never swap world directories alone. Each needs its own config, portal file, player data and LOD database.

The import script expects the ZIP at /root/soroterros-download.zip and a pre-created staging directory with the copied runtime, mods, whitelist and config. Run the import once. Soroterros-stage.service runs the forced 26.4.1 conversion. The pilot script waits for startup, sets the border, checks Eye targeting and starts a 32-chunk DH pilot. It requests the 384-chunk-radius build only if the pilot passes. Use journalctl -u soroterros-pilot and /srv/soroterros/logs/latest.log to check progress. Use soroterros.service for future restarts without --forceUpgrade.

When switching publicly, stop both services cleanly. Preserve Graloterion as a complete directory and retain its DH level key. Keep the production systemd working directory, console and backup paths aligned. Smoke-test Soroterros locally and from the public Java port after switching. Client gameplay, actual Eye throws and portal travel need in-game verification.
