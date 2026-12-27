# Playing Cruis’n USA Deluxe on Windows

[Project home](README.md) · [Report a problem](TESTING.md#reporting-a-problem)

These are the setups we tested with **v0.9.0 Public Preview Z10 and Z10a**. The patchers make the same game. Keep your existing `.z64` if you already built it successfully.

Start with **8 MB, Standard, 4:3, Letterbox Off** in Deluxe. Use a fresh boot when you change emulator settings. Save states can carry old settings into a new test.

**The patcher printed `playable_rom: false`. Did it fail?** That line describes temporary resources for the ending. If the patcher finished with **ROM created successfully**, the final file passed a separate check. Open the resulting `.z64` directly. The expected size is 67,108,864 bytes (65,536 KB in Windows). Size alone cannot confirm a match.

<details>
<summary>Check a copy you moved to another device</summary>

The SHA-256 of the finished Z10 or Z10a game is `1b9395f75aac33cc315c18d11ab51c878558407787cbd78656ea9d62cbbe1447`. Compare this with the output file, not the source ROMs or patcher ZIP. Please share only the result, never the game file.

</details>

**Pink or green patches on the road at night?** [See the two BizHawk lighting fixes](#rainbow-colors-under-streetlights-or-the-helicopter). You can keep the same patched file.

Choose your emulator to jump to its settings.

[RetroArch](#retroarch-1222) · [Gopher64](#gopher64-128) · [ares](#ares) · [LunaProject64](#lunaproject64-373) · [Project64](#project64-3015664) · [BizHawk](#bizhawk-2111) · [n64emu](#n64emu-001-libretro-core) · [Trailer capture settings](#trailer-capture-settings)

## RetroArch 1.22.2

On Windows x64, use **Nintendo - Nintendo 64 (n64emu)**. Updating an installed core doesn't switch a game to a different core.

1. In **Online Updater**, select **Update Core Info Files**. Then open **Core Downloader** and choose **Nintendo - Nintendo 64 (n64emu)**. If the downloader is missing, see [Libretro's core installation guide](https://docs.libretro.com/guides/download-cores/).
2. Choose **Load Core** and select **n64emu**. Choose **Load Content** and open the patched `.z64` directly. If prompted, choose **n64emu** again. Skip any old playlist entry or saved state for this test.
3. The tested core defaults were **Cycle timing → On** and **Disable Expansion Pak → Disabled**. Leave them there for 8 MB. If the game already opens on a different video driver, keep it.

We reached the **Press Start** version card with the public game on Direct3D 11, OpenGL, OpenGL Core and Vulkan. With Direct3D 11 we continued through 8 MB setup and into a Golden Gate Park race using a controller replay. If a new Controller Pak prompts you to create a save, press **Start** to accept. The same ROM stalled on startup with the default Mupen64Plus-Next and ParaLLEl N64 cores in our OpenGL Core tests. We stopped those tests after 115 seconds. Other computers and builds may behave differently.

With Direct3D 11 and n64emu we also drove Golden Gate Park at night using Fixed, Moonlit 1 and Native sky resolution. The streetlights lit the road without pink or green patches.

If RetroArch still closes before the first screen, please tell us your operating system, RetroArch version, exact core name, video driver and whether your original N64 game starts with that core. An excerpt from the end of a [RetroArch log](https://docs.libretro.com/guides/generating-retroarch-logs/) helps. Remove names and personal file paths first.

## Gopher64 1.2.8

For a quick start on Windows x64, we drove through Golden Gate Park with a fresh copy of [Gopher64 1.2.8](https://github.com/gopher64/gopher64/releases/tag/v1.2.8) at its defaults.

1. Open the patched `.z64` in Gopher64. You can also drag it onto the Gopher64 executable in File Explorer.
2. If you have changed settings before, leave **Disable Expansion Pak** and **Overclock** off. We used 1× rendering, widescreen off and VSync on. Map **Start**, **A**, **Z** and the analog stick for Player 1.
3. Press **Start** on the Deluxe version screen. Choose **8 MB**, **Standard**, **4:3** and **Letterbox Off**. Press **Start** again to continue. If you want to create a save on a fresh Controller Pak, accept the prompt with **Start**.

We checked a regular launch to the version screen. A separate controller replay drove the car onto the Golden Gate Bridge using **Z** to accelerate. We also checked Golden Gate Park at night with Fixed, Moonlit 1 and Native sky resolution. The streetlights lit the road without pink or green patches. These were single-player checks on Windows. Android and audio sync are untested here.

## ares

The version matters. With the same verified game on Windows x64, [standalone ares v130.1](https://github.com/ares-emulator/ares/releases/tag/v130.1) reached **Press Start**. In v147 and v148 the emulator reported a boot timeout before that screen. Changing the memory size or forcing the interpreter in v148 didn’t resolve it in our tests.

1. Use **Nintendo 64** as the system in ares v130.1. Leave the default video settings in place. Our run used Vulkan with paraLLEl-RDP.
2. Load the patched `.z64` from a fresh start. Watch for the blue warning screen followed by the Deluxe version card.
3. If you want a setup we tested in a race, use [Gopher64](#gopher64-128) or [RetroArch with n64emu](#retroarch-1222).

This check covers startup only in standalone ares. BizHawk’s bundled cores have their own settings below.

## LunaProject64 3.7.3

Use this setup if the window title says **Luna’s Project64**. We tested [Luna 3.7.3](https://github.com/Luna-Project64/Luna-Project64/releases/tag/v3.7.3) with its bundled graphics, RSP and audio plugins. Keep your controller plugin. You can open the patched game directly even if the ROM list is empty.

1. With no game running, choose **File → Select profile…**. Note your previous profile so you can restore it for other games.
2. Use the individual buttons for **CPU → Interpreter**, **Memory → Basic** and **Graphics → LLE**. If the profile name changes to **Custom**, leave it there. Choosing another preset resets the individual choices. Check **Reduce input delay** and click **Apply** once. **Basic** controls how Luna handles memory. Set the amount of memory in step 4.
3. Choose **File → Open ROM** and open your patched `.z64`. Wait for the **Cruis’n USA Deluxe** version card and leave it on screen.
4. Before pressing Start, press **Ctrl+T**. Select **Config: Cruis'n USA** on the left. Set **Memory size** to **8 MB**, check **Delay SI interrupt** and click **OK**.
5. Press **F12** to end emulation. Open the same `.z64` again from **File → Open ROM**. Start fresh without loading a save state.
6. In Deluxe, choose **8 MB**, **Standard**, **4:3**, **Letterbox Off** and **Attract Mode → N64**. Press Start to continue, then press Start again at the one-controller notice.

**Stuck on the Nintendo copyright screen?** We reproduced this with **Delay SI interrupt** off. Check step 4 and restart the game. The **Delay DP interrupt** checkbox is a separate setting.

**Seeing “Unknown Title”?** That prompt belongs to RetroAchievements. Dismiss it and leave Deluxe unlinked to the original game's achievement set. We tested with RetroAchievements off.

For the Arcade intro, see the [optional timing fix](#optional-fix-for-the-arcade-intro). The N64 attract setting works without that file and still lets you choose the arcade soundtrack.

## Project64 3.0.1.5664

If you see **Unknown memory action** or **Fatal Error: Stopping emulation** when you open the game, try these settings before rebuilding your ROM. We reproduced both errors with a verified copy.

1. Close Project64. Download `Project64.zip` from the [Luna’s Project64 v3.7.3 release](https://github.com/Luna-Project64/Luna-Project64/releases/tag/v3.7.3). Copy just the following two files into the matching folders of the regular Project64 3.0.1 installation. Keep its bundled GLideN64 and your controller plugin.
   - `Plugin\RSP\parallel-rsp.dll`
   - `Plugin\Audio\AziAudio.dll`
2. In Project64, open **Options → Configuration** (Ctrl+T). Clear **Hide advanced settings** and apply.
3. Use **File → Choose ROM Directory** if needed. In the ROM list, right-click the patched game and choose **Edit Game Settings** before starting it.
4. Set these options for Deluxe. Leave the other timing options at their defaults.

| Setting | Tested value |
| --- | --- |
| CPU core style under Recompiler | Interpreter |
| Memory size | 8 MB |
| Counter factor | 2 |
| Delay SI interrupt | On |
| Video | GLideN64 rev.c36ffa9 |
| RSP | ParaLLel Launcher RSP Plugin v1.1.2 |
| Audio | LINK’s Azimer’s Audio v0.70 WIP 10 |
| Graphics HLE and Audio HLE | Both off |

### Optional fix for the Arcade intro

If you hear the race theme while MIDWAY is still spinning for several seconds, Project64 is taking too long to load the demo. You can keep **Attract Mode → Arcade** with the following fix.

1. Close Project64. [Download Deluxe-Z10.enh](https://raw.githubusercontent.com/panoramicgreen/Cruisn-USA-Deluxe/main/Deluxe-Z10.enh). If the browser shows text, save it as `Deluxe-Z10.enh`. Check that Windows didn’t add `.txt`.
2. Place it in `Config\Enhancements\` under Project64. The file enables itself for the Z10/Z10a game ID. Start the game from a fresh boot.
3. Select **Arcade** on the Deluxe setup screen. Continue past the one-controller notice, then let the intro play without pressing Start again. Expect the Ultra 64 announcement over the rotating logos. A short overlap as the music starts is normal.

The file lets a waiting logo draw proceed during the demo load when the graphics tasks are idle. It changes a temporary value in emulated memory. It leaves the ROM, patcher, saved game and audio files alone. To undo it, close Project64, move the file out of the Enhancements folder and restart.

You can also choose **Attract Mode → N64** to skip the Arcade sequence. This leaves the in-race soundtrack selection alone. **Mixed** can still play the Arcade intro.

## BizHawk 2.11.1

1. With the game closed, choose **Config → Preferred Cores → N64 → Mupen64Plus**.
2. Under **Config → Core Settings → For Consoles → Mupen64Plus**, check **Use Expansion Slot** for 8 MB. If you change it, return to this submenu.
3. Open **Video Plugins**. In **Global**, set **Core Type** to **Pure Interpreter**, **Rsp Plugin** to **cxd4 LLE** and **Active Video Plugin** to **Angrylion**. On the **Angrylion** tab set **Use Bob Deinterlacer** to **True** and save.
4. Choose **File → Open ROM** and open the patched `.z64` without loading a state. If you want the optional F3DEX3 fix below, stop at the Deluxe version notice before pressing Start.

### Rainbow colors under streetlights or the helicopter

If the road flashes pink or green, you have two options. [Keep F3DEX3 with the optional script](#keep-f3dex3-in-bizhawk) or press **B** at the course map. Choose **Extras → A/V Setup → Renderer → Original** inside Deluxe and press **B** to save. Return to the map and start a new race. Both options let you keep **Object Lighting** and **Headlights** on and use your existing ROM.

With **F3DEX3**, we reproduced the colored patches under the streetlights in Golden Gate Park and around the helicopter spotlight on US 101. **Original** cleared them in both tests. The streetlights cast softer pools on the pavement, and the helicopter beam stayed visible and warm white.

On Golden Gate Park, turning off Object Lighting or switching BizHawk’s video plugin to GLideN64 still left the colored patches.

We traced the patches to how the cxd4 RSP plugin handles color data from F3DEX3. Changing the in-game renderer to **Original** is the simplest workaround. To keep the newer renderer in BizHawk, use the optional fix below.

### Keep F3DEX3 in BizHawk

This optional script is for **BizHawk 2.11.1, Mupen64Plus, cxd4 and 8 MB** with the settings above. It works with the existing **Z10 or Z10a** game. It changes four instructions in BizHawk’s in-memory copy of the 8 MB renderer. It leaves your file on disk and the patcher untouched.

1. Open [Deluxe-Lighting.lua](Deluxe-Lighting.lua) and click **Download raw file**. Keep the .lua extension.
2. Open the game fresh, without a save state. Stop at the **Cruis’n USA Deluxe version notice** after the PanoramicGreen logo. Leave **Press Start to Continue** on screen.
3. In BizHawk, open **Tools → Lua Console → Script → Open Script** and choose **Deluxe-Lighting.lua**. Look for **Deluxe lighting: Applied.** The script runs once. Seeing zero active scripts after the confirmation is normal.
4. Return to the game, press Start and select **8 MB**. In **Extras → A/V Setup → Renderer**, choose **F3DEX3**. Keep **Object Lighting** and **Headlights** on. Start a new race.

Run the script again each time you reopen the game. If you missed the version notice, close and reopen the ROM. To undo the change, reopen it without running the script or loading a state. If your setup differs, **Original** remains available without the script.

We checked the streetlights in Golden Gate Park and the US 101 helicopter spotlight with F3DEX3 active. Both cast soft light without the pink or green patches. These checks cover single player with Standard resolution, 4:3, Letterbox Off, the default limiter, Fixed Moonlit 1 and Native sky artwork. We also tested the start of Golden Gate Park with two players in 16:9 vertical split. Both views showed normal lighting with the same Standard, Moonlit 1 and timing settings. Other BizHawk versions and display combinations remain unverified with the script. [n64emu](#n64emu-001-libretro-core) also passed both checks without a script.

## n64emu 0.01 (libretro core)

Set **Cycle timing** to **On** and **Disable Expansion Pak** to **Disabled** for 8 MB. Restart the core for the changes to take effect. The night lighting tests below ran the core directly through libretro. See the separate [RetroArch test](#retroarch-1222) above for the Windows frontend.

With **F3DEX3** selected in Deluxe, we saw warm light under the streetlamps in Golden Gate Park and a warm white helicopter spotlight on US 101. Neither showed the pink or green patches seen in BizHawk. We used the public Z10a output with Standard resolution, 4:3, Letterbox Off, the default frame limiter, Fixed Moonlit 1 and Native sky resolution.

The lighting tests used the core’s default rendering scale.

## Trailer capture settings

We used a custom build of **n64emu** to record the Z10 trailer. You can play Z10 or Z10a with the [downloadable RetroArch core](#retroarch-1222). Start with its default rendering scale, Cycle timing On and the Expansion Pak enabled.

For the trailer we selected **Standard** in Deluxe and rendered at **4× internal resolution** in the emulator. That setting sharpens the picture. The San Francisco clip also used a separate speed increase.

| Trailer shot | Settings in Deluxe | Capture settings in n64emu |
| --- | --- | --- |
| San Francisco at 60 FPS (00:11) | Standard, 16:9, Letterbox Off, Noon, frame limiter **Unlocked** | 4× internal rendering, 4× emulated CPU speed and fast graphics emulation with component timing off |
| US 101 helicopter | Standard, 16:9, Letterbox Off, Starry Night 1, 2× sky artwork | 4× internal rendering |

The 60 FPS clip shows what the game can do with emulator overclocking. Choosing Unlocked alone won’t guarantee 60 FPS. The downloadable core may offer different options, and performance on an actual Nintendo 64 varies.

## What we checked

- **LunaProject64 3.7.3** reached a playable Golden Gate Park race with N64 attract and no timing file. In a separate test with the optional timing file, the first Arcade demo reached the Golden Gate Park grid. We haven’t checked the full Arcade loop in Luna.
- **Project64** reached Golden Gate Park and the results screen. With the optional enhancement, the Arcade intro reached the grids at Golden Gate Park, Beverly Hills, Grand Canyon and Chicago.
- **BizHawk 2.11.1** ran Golden Gate Park and US 101 with both in-game renderers. We checked the Original workaround and the optional F3DEX3 script with the same night settings.
- **n64emu 0.01** ran both night lighting checks in single player with 8 MB and F3DEX3. Arcade intro timing remains unverified on both BizHawk and n64emu.

These are spot checks, mostly in single player. They don’t cover every track, display mode, controller or PC. If something goes wrong, include your exact emulator, plugins, memory setting, attract mode and whether the optional timing file was installed. Please keep ROMs and save states off public issues.
