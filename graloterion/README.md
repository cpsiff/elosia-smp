# Graloterion SMP on 26.4.1

Install Graloterion-1.0.0.mrpack in a fresh Prism instance and use Java 25. Join 130.51.23.69. The old instance is for 1.21.5. Keep both caches separate. Simple Voice Chat is a beta build. Shader rendering and voice still need an actual client test.

World by McMeddon. Original Java ZIP SHA-256 C7EC90E7E0B5D845557B5CB6B137E68E29CF0FE23C3FD32B85BE61E5DB35FBEF. The archive uses mixed chunk versions. Exclude editor backups and session.lock. On the first isolated 26.4.1 launch run --forceUpgrade, then remove that flag for normal starts. The portal mod is server-only and points the Eye tag to the nearest of five verified portal layouts. The coordinate file contains spoilers.

The production directory and console remain /srv/elosia and /run/elosia/console. Use Admin.ps1 and the same SSH credentials. The service pins Java 25. The archived Elosia directory retains its original caches and player data. Rollback requires stopping the server, swapping the complete directories, and restoring the original unit with an explicitly pinned Java 21 path. Never open the 26.4.1 world with 1.21.5.

The live DH server uses CHUNKS_ONLY with PRE_EXISTING_ONLY. The initial default SURFACE_THEN_CHUNKS could show seed-based terrain before actual custom chunks replaced it. The original server-side Overworld cache was archived. The levelKeyPrefix was changed to graloterion-chunks-v1 so reconnecting clients get a fresh cache automatically.
