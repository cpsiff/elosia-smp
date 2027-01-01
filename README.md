# Soroterros SMP

**New player? [Follow the illustrated install and join guide](docs/JOIN.md).** [Optional agent setup](docs/SETUP-AGENT.md).

Join **130.51.23.69** from Java **26.4.1**. Import the [Graloterion pack](graloterion/Graloterion-1.1.0.mrpack) into a fresh Prism instance and use Java 25. The [deployment notes](graloterion/README.md) describe the current setup. See the [Soroterros deployment notes](soroterros/README.md) for the live world and Graloterion rollback.

## Archived Elosia instructions

Private Java survival for five friends in MO, WI and MI. The original 1.21.5 server copy was removed at the owner's request. Start with [operations](OPERATIONS.md). Read AGENTS.md before changing anything.

## Join from Windows

1. Install [Prism Launcher](https://prismlauncher.org/download/windows/), finish the wizard, enable automatic Java management or select 64-bit Java 21. Add your Microsoft account under Accounts. Authenticate privately with Microsoft.
2. Download Elosia-0.1.0.mrpack from this repo. In Prism choose Add Instance → Import → Browse, select that file and confirm. Keep each release in its own instance. The file contains a manifest and settings. Prism fetches the mods.
3. In Edit → Settings allocate 4096 MB initially, or 6144 MB on a machine with 16 GB or more. Launch once without shaders. Set Distant Horizons to 128 chunks, then try 192 or 256 with good frame times. Leave normal distance at 12. Voice chat is optional to use. Press V to configure it.
4. Send the admin your Java name privately for the whitelist. Join the announced address consistently. Follow the client cache instructions in OPERATIONS.md.
5. For updates keep the old instance until the replacement has joined successfully. Never sync a whole Prism folder between people.

## Desktop administration

Clone the private repo with GitHub Desktop or git clone, open the clone as a Codex project and ask Codex to read AGENTS.md and OPERATIONS.md. Pull before work and push the updated handoff afterwards. Git carries the project context, not the chat or machine credentials. Provision separate SSH keys per machine when the VPS exists.

## Pack maintenance

Minecraft 1.21.5, Fabric Loader 0.20.1. The index pins exact files and hashes. Run Build-Pack.ps1 with PowerShell in a clean checkout after bumping versionId to a new filename. It refuses to overwrite an existing archive. Test on a fresh Prism instance before distribution. Do not add world files, caches or account data to the pack.







