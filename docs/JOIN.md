# Join the Soroterros Minecraft server

| You need | Value |
|---|---|
| Game | **Minecraft Java Edition 26.4.1** |
| Launcher | **Prism Launcher** |
| Modpack | **Graloterion 1.1.0** (the same pack works on Soroterros) |
| Server address | **130.51.23.69** |
| Java runtime | **Java 25**, normally installed automatically by Prism |

Use your own Microsoft account that owns **Minecraft Java Edition**. The server has a whitelist. If Carter hasn’t added you yet, send him the Java username shown in your launcher. You can also hand the setup to a computer-control assistant. [Optional agent instructions](SETUP-AGENT.md)

The screenshots show Prism Launcher 12.0.0 on Windows. The labels are the same on macOS and Linux, though the native file picker looks different.

## 1. Install Prism Launcher

1. Open [Prism Launcher’s official downloads](https://prismlauncher.org/download/).
2. Choose your operating system.
   - **Windows:** Download the **Installer** for **x64** on a typical Intel or AMD PC. Choose **ARM64** only if Windows reports an ARM-based processor. Open the downloaded EXE and follow the installer. If it offers the Microsoft Visual C++ Redistributable, let that installation finish too.
   - **macOS:** Download the macOS build for your processor if offered a choice. **Apple Silicon** is for M-series Macs. **Intel** is for older Macs. Open the download and move **Prism Launcher** to **Applications**.
   - **Linux:** Use an official package from the download page. The official Flatpak is an option if you want Prism to manage Java for you.
3. Open **Prism Launcher**. In **Quick Setup**, choose your language and click **Next** in the lower-right corner. On the **Appearance** screen, leave the defaults or pick a theme and click **Next**.

![Prism Quick Setup language page with Next in the bottom right](images/01-language.jpg)

## 2. Sign in to Minecraft

1. In **Quick Setup**, click **Add Microsoft account**. If you already finished the wizard, click **Accounts** in the upper-right corner of Prism, then **Manage Accounts → Add Microsoft**.
2. Follow the Microsoft sign-in prompt. If Prism shows a code, use the Microsoft link displayed in the dialog and enter that code yourself. Use the account that owns Java Edition.
3. After Microsoft confirms sign-in, go back to Prism and wait for your Minecraft profile to appear. Click **Finish** if the setup wizard is still open.

![Prism first-run sign-in screen with the Add Microsoft account button](images/02-account.jpg)

## 3. Import the modpack using its link

1. In Prism, click **Add Instance** in the upper-left corner.

   ![Prism's main window with Add Instance in the upper-left corner](images/03-add-instance.jpg)

2. In **New Instance**, click **Import** in the left sidebar. Paste the URL below into **Local file or link to a direct download**, the field immediately to the left of **Browse**.

   ```text
   https://raw.githubusercontent.com/cpsiff/elosia-smp/main/graloterion/Graloterion-1.1.0.mrpack
   ```

   ![Prism New Instance dialog with Import selected and the direct-download field beside Browse](images/04-import.jpg)

3. You can name the instance **Soroterros SMP** in the **Name** box. Click **OK**. Prism fetches the pack and downloads its mods directly.
4. When the new tile appears, select it and click **Launch** on the right, or double-click it. The first launch can take a few minutes.

If Prism can’t fetch the link, [download the same .mrpack in your browser](https://raw.githubusercontent.com/cpsiff/elosia-smp/main/graloterion/Graloterion-1.1.0.mrpack). Leave the file intact. Back in **Add Instance → Import**, click **Browse**, choose the file in **Downloads**, then click **Open → OK**.

The pack does not include anyone’s keybinds or controls. A new instance starts with default controls and a 12-chunk vanilla render distance. Customize your keys in Minecraft under **Options → Controls → Key Binds**.

## 4. If Prism asks for Java

1. In the main Prism window, open **Settings → Java**.
2. Enable **Autodetect Java version** and **Auto-download Mojang Java**. Click **OK**, then launch the pack again.
3. If those options are unavailable, download and install a matching **Java 25** runtime from [Eclipse Adoptium’s Java 25 downloads](https://adoptium.net/temurin/releases/?version=25). Select your OS and architecture. Then right-click the pack in Prism and choose **Edit → Settings → Java**. Enable the instance's Java override, click **Auto-detect**, pick the **25** entry, and close the settings.
4. If you previously set a Java path for this instance and it points to Java 21 or older, clear that override or select Java 25 before relaunching.

## 5. Join Soroterros

1. At the Minecraft main menu, click **Multiplayer**. If a first-time online-play notice appears, click **Proceed**.

   ![Minecraft 26.4.1 title screen with the Multiplayer button in the middle](images/05-multiplayer.jpg)
2. Click **Add Server** at the bottom of the multiplayer screen.
3. Enter **Soroterros SMP** for **Server Name**. Enter **130.51.23.69** for **Server Address**. Leave the other settings at their defaults, then click **Done**.

   ![Add Server dialog with Soroterros SMP and 130.51.23.69 entered, above the Done button](images/06-add-server.jpg)
4. Select **Soroterros SMP** in the list and click **Join Server**. You can also double-click the server entry.

## 6. Give Distant Horizons time on the first visit

Nearby terrain should show up first. Distant mountains and ocean fill in as your client downloads and renders the LODs. Standing somewhere with a wide view for a few minutes helps. The cache stays in this Prism instance for later sessions.

If the game feels sluggish, open **Options**, click the **Distant Horizons** button beside the FOV control, and start with **128 chunks** of DH render distance. You can raise it later. The full-screen map defaults to **M**, which can also trigger Simple Voice Chat. If that happens, open **Options → Controls → Key Binds**, find **Xaero's World Map → Open World Map**, and assign an unused key. You can also move **Simple Voice Chat → Mute Microphone** to another key and keep **M** for the map.

## If you get stuck

| What you see | What to do |
|---|---|
| **You are not whitelisted** | Send Carter your exact Java username. You can retry once he adds it. |
| **Failed to verify username** or **Invalid session** | Quit Minecraft, refresh or sign in again under Prism’s **Accounts**, and relaunch. |
| **Incompatible version** or **missing mods** | Launch the imported **1.1.0** Prism instance. If needed, re-import the download as a new instance. |
| **Java version error** | Follow step 4 and make sure the instance is using **Java 25**. |
| **Cannot connect** | Check the address is exactly **130.51.23.69**. If it still fails, send Carter the exact error or a screenshot. |
| **Distant terrain is patchy** | Wait for the LODs to stream. If it stays incomplete, tell Carter where you were standing and what you saw. |
