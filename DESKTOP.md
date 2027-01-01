# Desktop setup for the server owner

## Open the project and install the client

1. Clone [cpsiff/elosia-smp](https://github.com/cpsiff/elosia-smp) in GitHub Desktop or run:

   ```text
   git clone https://github.com/cpsiff/elosia-smp.git
   ```

2. Open that local folder in Codex as a project. Ask it to read AGENTS.md, DESKTOP.md and LIVE.md, then install the current client and set up this desktop for administration.
3. Use [the player guide](docs/JOIN.md) to install Prism, import the pack and join. Complete Microsoft sign-in yourself. The pack doesn’t transfer your laptop’s controls. If you want the same bindings, ask Codex to migrate just the keybinds from the laptop’s Minecraft options.txt into the new instance after both games are closed.

## Enroll the desktop for SSH

The public repository carries setup instructions. CloudFanatic access and the laptop’s private SSH key stay outside Git.

1. On the desktop, use PowerShell to create a dedicated Ed25519 key. If the key already exists, reuse it or choose a new filename. Never overwrite an existing key. A passphrase is recommended if your SSH agent is available.

   ```powershell
   $adminDir = Join-Path $env:LOCALAPPDATA 'ElosiaAdmin'
   New-Item -ItemType Directory -Force $adminDir | Out-Null
   $key = Join-Path $adminDir 'elosia_desktop'
   if (!(Test-Path -LiteralPath $key)) { ssh-keygen.exe -t ed25519 -f $key -C 'elosia-desktop' }
   Get-Content -LiteralPath "$key.pub"
   ```

2. Transfer **only** the single public line, starting with ssh-ed25519, to the existing laptop Codex session or the owner in the CloudFanatic console. Add it as a new line in /root/.ssh/authorized_keys. Keep the laptop entry and protect the file with mode 600. The private file has the same name without .pub and stays on the desktop.
3. Verify and pin the server’s host key. The fingerprint below was read from the running VPS. If it differs, check through the authenticated provider console or the trusted laptop before proceeding.

   ```powershell
   $serverKey = ssh-keyscan.exe -T 10 -t ed25519 130.51.23.69 2>$null
   if (!$serverKey) { throw 'No SSH host key returned' }
   $serverKey | Set-Content -Encoding ascii "$key.hosts"
   ssh-keygen.exe -lf "$key.hosts"
   ```

   Expected fingerprint **SHA256:nh2/rDvP24Ml257EwxVx7XnAgW2UM1a1BOvpIELeCa4**.

4. If you protected the key with a passphrase, load it into your SSH agent with ssh-add.exe before using Admin.ps1 in batch mode. From the repo folder confirm access with a read-only command:

   ```powershell
   ./Admin.ps1 -Key $key -Command 'list'
   ```

   Use the same -Key argument for subsequent commands. The script is configured for the original laptop identity when no key is passed.
