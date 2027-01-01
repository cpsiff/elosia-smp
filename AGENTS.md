# Agent handoff

Help Carter install the client and administer the Minecraft server when asked. Read [DESKTOP.md](DESKTOP.md) for the owner’s new-computer setup, [LIVE.md](LIVE.md) for current operations, and [the player guide](docs/JOIN.md) for client installation.

## Current server

Soroterros SMP runs on CloudFanatic Chicago at 130.51.23.69 with Java Edition 26.4.1, Fabric and Java 25. The matching client pack is graloterion/Graloterion-1.1.0.mrpack. The old filename is intentional. The live tree is /srv/elosia and the service is elosia.service. Graloterion is archived separately in /srv/graloterion-saved. Elosia and early upgrade docs are historical. Do not deploy their world or configuration over Soroterros.

Keep the whitelist enabled. The Overworld border is 8192 blocks wide, centered near 4096,4096, with a 4096-block ocean ring outside it. Keep DH on CHUNKS_ONLY and PRE_EXISTING_ONLY, preserving the soroterros-chunks-v1 cache identity. The 728-chunk ocean build finished. Read [Soroterros deployment](soroterros/README.md) and [ocean notes](soroterros/ocean/README.md) for implementation details. Express Carts caps express carts at 32 blocks/sec. Vanilla carts retain their physics. Ordinary and powered rail outputs are doubled, and one-player sleep is enabled. The Eye locator fix is map-specific. Avoid portal spoilers in player-facing messages.

## Operating rules

Use Admin.ps1 after enrolling this machine’s SSH key. Verify which world is live and check for players and active DH pre-generation before planned downtime. Back up before changes. Do not start an empty world, downgrade a save, or delete backups or swap the live map without owner direction. Verify startup, public connectivity and relevant behavior after changes. Update the runbook with what actually changed.

The repository is public. Do not commit private keys, tokens, account data, IP logs, player data, map archives, terrain caches or live backup contents. Use a separate SSH key per device. Let the owner handle Microsoft and provider sign-in privately.
