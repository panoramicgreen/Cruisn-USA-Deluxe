# Playing Cruis’n USA Deluxe on Windows

[Project home](README.md) · [Report a problem](TESTING.md#reporting-a-problem)

These are the setups we tested with **v0.9.0 Public Preview Z10 and Z10a**. The patchers make the same game. Keep your existing `.z64` if you already built it successfully.

Start with **8 MB, Standard, 4:3, Letterbox Off** in Deluxe. Use a fresh boot when you change emulator settings. Save states can carry old settings into a new test.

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

Choose **Mupen64Plus** for Nintendo 64. Set the CPU to **Pure Interpreter**, RSP to **cxd4** and video to **Angrylion**. Enable **Bob Deinterlacer** and leave **Disable Expansion Slot** unchecked for 8 MB. Reboot the core after changing settings.

## n64emu 0.01 (libretro core)

Set **Cycle timing** to **On** and **Disable Expansion Pak** to **Disabled** for 8 MB. Restart the core for the changes to take effect. This test ran the core directly through libretro. We haven’t verified a specific RetroArch frontend version.

## What we checked

- **Project64** reached Golden Gate Park and the results screen. With the optional enhancement, the Arcade intro reached the grids at Golden Gate Park, Beverly Hills, Grand Canyon and Chicago.
- **BizHawk and n64emu** both reached the garage and drove on Golden Gate Park. Arcade intro timing hasn’t been verified on these two setups.

These are single-player spot checks. They don’t cover every track, display mode, controller or PC. If something goes wrong, include your exact emulator, plugins, memory setting, attract mode and whether the optional timing file was installed. Please keep ROMs and save states off public issues.
