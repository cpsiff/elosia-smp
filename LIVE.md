# Chicago host

CloudFanatic Chicago Cloud Gen 2, Ubuntu 24.04, monthly USD 18, 8 Xeon Platinum 8160 vCPUs, 8 GB memory, 200 GB storage. Owner controls billing. Connect to 130.51.23.69 on default Java TCP 25565. Simple Voice Chat uses UDP 24454. Keep the hostname identical across sessions to encourage cache reuse.

## Admin access

On the laptop run ./Admin.ps1 for service status and ./Admin.ps1 'list' for a console command. Use ./Admin.ps1 'whitelist add PlayerName' only for owner-approved accounts. No RCON. For Linux operations connect with the same identity and host checks as the script. The systemd unit runs Java as elosia. Use systemctl restart elosia for restarts, journalctl -u elosia for startup failures and /srv/elosia/logs/latest.log for game logs.

Each computer needs a separate SSH key. On desktop generate a fresh Ed25519 key under a private user directory. Have the owner add only its public half via the existing laptop session or provider console to root's authorized_keys. Never commit private keys. Pin the ED25519 host key to a file beside the identity with suffix .hosts after checking its fingerprint against the provider console. The laptop initially used SSH trust on first use for the IP shown in the authenticated panel. Its observed host fingerprint was SHA256:nh2/rDvP24Ml257EwxVx7XnAgW2UM1a1BOvpIELeCa4. Pass -Key with the desktop identity path. Use an SSH agent for passphrase-protected keys.

## Production files

Live files reside in /srv/elosia. Keep the pristine archive outside the service directory. Use /etc/systemd/system/elosia.service and the matching deploy files. Admin commands go through /run/elosia/console. Keep access limited to the service account and root. To update always back up, stage the upgrade on a copy first, stop the service before changing map files and recheck the three portal targets. Do not sync player identities into Git.

## Launch record

Hosted EULA accepted by the owner. Production is enabled at boot. Java 21, 5 GB heap, three DH workers. Border width 6144 centered at 2560 2560 includes a 512-block buffer beyond the nominal square on every side. Vanilla border effects in other dimensions need in-game verification, particularly End gateway destinations. Do not shrink further. The nearest End city and Nether fortress were found by the live locator. No player traversal has been tested. The command below was started with PRE_EXISTING_ONLY. It does not automatically resume after a restart. Check status before restarting and check coverage afterwards.

    ./Admin.ps1 'dh pregen status'
    ./Admin.ps1 'dh pregen start minecraft:overworld 2560 2560 272'
    ./Admin.ps1 'tick query'
    node status.mjs

The initial radius covers the square corners. Keep clients on the same IP, test sightlines near the border and check cache reuse on reconnect. Server LOD data is not bundled with the pack. Server bandwidth limit is 1500 KB/s per player. The base map references a missing Axiom data pack. Startup succeeded without the editor mod.

## Recovery

Daily backup timer at 10:15 UTC. Check systemctl list-timers elosia-backup.timer and journalctl -u elosia-backup.service. Run systemctl start elosia-backup.service to make an extra copy. Backup script uses save-off, save-all flush and save-on. Check that autosave was re-enabled in latest.log. Timestamped directories in /var/backups/elosia contain live data, excluding regenerable DH databases. Seven-day local retention. CloudFanatic backups were selected at order time. Provider restore and independent recurring off-site backups remain unverified.

Test a restore in a separate directory as an unprivileged user with a loopback-only server and different Minecraft and voice ports. Preserve the production folder, verify the restored level, player data, whitelist and mod hashes. Only replace a stopped live instance with explicit owner approval.
