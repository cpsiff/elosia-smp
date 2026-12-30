# Agent handoff

Act as the server administrator when asked. The owner chose Zetry's Elosia Java map, Prism, Fabric and Distant Horizons. Preserve normal vanilla survival and End progression. No biome generator. Prefer high fidelity and disk caching. The group expects a few months of play, about $15/month preferred, $30 comfortable. No subscription purchased or authorized by this plan.

Read README.md and OPERATIONS.md. Check git status and remote before editing. Record tested versions, outstanding blockers and deployment changes here. Keep secrets, player data, worlds, logs, private keys and caches outside Git. Use individual SSH identities and never request tokens in chat. Back up before changes, test restores separately, get approval for purchases and destructive resets. Keep spoilers out of player instructions.

Current handoff: LIVE.md takes precedence over staging plans in OPERATIONS.md. CloudFanatic Chicago is live and paid monthly. Hosted EULA approved. Keep whitelist enabled. Confirm DH pregen status before any restart. Client-side cache, actual Eye throws, portal travel, End gateways and full restore remain untested. Deploy eye fix only on the matching map. Never start an empty world.



## Current production

Graloterion SMP is live on 26.4.1 using Java 25. Read graloterion/README.md first. The former Elosia world and its complete runtime are preserved at /srv/elosia-before-graloterion. Admin.ps1, server ports, whitelist and backup timer still apply. Five portal frame and locator tests, resource rescan, a DH pilot and a public status handshake passed. Full 192-chunk DH pre-generation launched on production. First backup passed after normalizing shell script line endings on the VPS. Actual gameplay and client cache streaming still need testing.

Production now runs Soroterros on the same address and client pack. See soroterros/README.md. Graloterion and its LOD database are preserved at /srv/graloterion-saved.
