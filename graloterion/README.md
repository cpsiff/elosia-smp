# Graloterion SMP on 26.4.1

Install Graloterion-1.1.0.mrpack in a fresh Prism instance and use Java 25. Join 130.51.23.69. The old instance is for 1.21.5. Keep both caches separate. Simple Voice Chat is a beta build. Shader rendering and voice still need an actual client test.

World by McMeddon. Original Java ZIP SHA-256 C7EC90E7E0B5D845557B5CB6B137E68E29CF0FE23C3FD32B85BE61E5DB35FBEF. The archive uses mixed chunk versions. Exclude editor backups and session.lock. On the first isolated 26.4.1 launch run --forceUpgrade, then remove that flag for normal starts. The portal mod is server-only and points the Eye tag to the nearest of five verified portal layouts. The coordinate file contains spoilers.

The production directory and console remain /srv/elosia and /run/elosia/console. Use Admin.ps1 and the same SSH credentials. The service pins Java 25. The owner requested removal of the old Elosia server directory and source ZIP. Any older routine backups expire under the normal retention policy. Never open the 26.4.1 world with 1.21.5.

The live DH server uses CHUNKS_ONLY with PRE_EXISTING_ONLY. The initial default SURFACE_THEN_CHUNKS could show seed-based terrain before actual custom chunks replaced it. The original server-side Overworld cache was archived during the rebuild and later removed at the owner's request. The levelKeyPrefix was changed to graloterion-chunks-v1 so reconnecting clients get a fresh cache automatically.


## Vanilla+ additions

Xaero's World Map opens as a full-screen map. There is no minimap in this pack. Client additions also include Mouse Tweaks, AppleSkin, and ShulkerBoxTooltip. Visual Workbench requires the updated pack on both sides. Double Doors and Collective run on the server. The pack manifest pins the mod files and hashes, with the platform requirements for each side. One-player sleep uses the vanilla percentage rule. Send the mrpack from this folder to the players.


## Rail transport

The server runs Express Carts 1.5.2+26.4.1. The Fabric jar is available at https://modrinth.com/mod/express-carts/version/8ZxrsLls. Install on the server only. Its persisted maxMinecartSpeed is 32.0, set through config expresscarts maxMinecartSpeed set 32. A regular minecart or chest minecart plus a redstone torch crafts the express equivalent. Standard carts retain vanilla behavior. The global minecart experiment stays disabled.

Install rail-recipes as elosia/datapacks/graloterion-rail-recipes. It preserves ingredients and doubles recipe output to 32 ordinary rails and 12 powered rails. Detector and activator rails are unchanged. Verified startup, enabled packs, and persisted speed. Ride and recipe-book checks still need a client.
