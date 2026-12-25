# Testing Cruis’n USA Deluxe

[Project home](README.md) · [Preview notes](CHANGELOG.md) · [Report a bug](https://github.com/panoramicgreen/Cruisn-USA-Deluxe/issues/new/choose)

## Reporting a problem

**A few seconds before a bug is often the best time to capture it.** Include the Deluxe build ID, console or emulator version, course, car, camera, race time or landmark, and the next few button presses. Describe what you expected and what you saw. A report is welcome even if you only saw the problem once.

A short video helps with stutter, flicker and scenery popping into view. For a freeze, tell us whether the music kept playing, whether the controls still responded and what was on screen. A photo of the whole display helps with clipping and stretched graphics.

### Playing on Analogue 3D?

**Please save a Memory if you can.** One Golden Gate Park Memory showed that the game had gone 296 bytes over its graphics buffer. A Washington, D.C. Memory helped us trace a freeze to a shortage of free memory. The data inside the file can reveal what the game was doing when it stopped.

1. With an SD card installed, create a Memory just before the problem. If the game freezes and the console menu still works, a second Memory at the freeze is valuable too.
2. On an original N64 controller, hold **Z + Start** and press **C-Up**. On an 8BitDo 64 controller, hold **Home** and press **D-pad Up**. Pin the Memory to keep it from being replaced.
3. Keep the original file from the SD card’s `Memories/N64` folder. The game folder may say **Unknown Cartridge**. Match the timestamp. The original file can look like an ordinary PNG and still contain the running game’s memory.
4. Tick the Memory box in the [bug report](https://github.com/panoramicgreen/Cruisn-USA-Deluxe/issues/new?template=bug_report.md). Include the 3DOS version, flash cartridge, speed setting and the exact build. See [private file sharing](#private-file-sharing) below.

A Gallery screenshot is useful for showing the picture. Keep the original Memory untouched for debugging. [Analogue’s Memories guide](https://www.analogue.co/support/3d/guide/3dos)

### Other consoles and emulators

| Platform | What helps most |
| --- | --- |
| Original N64 | Jumper Pak or Expansion Pak, flash cartridge and firmware, video connection, display and a photo or clip. |
| ModRetro M64 | Firmware, cartridge, any speed or video overrides, and a clip showing the lead-up. A phone recording is fine. |
| Emulator | Exact emulator and core versions, renderer or graphics plugin, memory, speed settings and any enhancements. Save a state a few seconds before the bug if supported. Include the steps from that point or a short input recording. |

[RetroArch with Mupen64Plus-Next](https://docs.libretro.com/library/mupen64plus/) and [n64emu](https://docs.libretro.com/library/n64emu/) support save states. Keep the exact build and core version handy. A state may only work with the setup that created it. If possible, also check whether the bug happens from a fresh boot.

**Using BizHawk?** A short [`.bk2` movie](https://tasvideos.org/Bizhawk/BK2Format) records controller inputs frame by frame. If you can repeat the bug, start recording from power-on and tell us where the problem starts. If you started from a save state, mention that too. Offer the recording privately in your report.

### Private file sharing

- **On GitHub**, attach a separate screenshot, photo or short clip that you’re comfortable sharing publicly. Check it for personal details first. [GitHub attachment guide](https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/attaching-files)
- **For a Memory, save state or input recording**, tick the matching box in your issue. These files can contain game data and save information. Please wait for PanoramicGreen to arrange a private upload before sending one. Keep it off the public issue, even if its extension is `.png`.
- When a private upload is arranged, put just the requested original capture in a ZIP. Re-saving, resizing or pasting a Memory into an image editor can strip out the data we need. Leave out ROMs, arcade ZIPs, unrelated saves and SD card folders.

## First run

1. Start from a full power-on or a fresh emulator boot. Avoid loading a state from a different build.
2. Let the silent splash run for about six seconds. The PanoramicGreen logo should follow for two seconds, then the version card should wait for Start.
3. On a second boot, try skipping each screen. Release Start between presses. Confirm the pre-game menu opens normally.
4. Record the memory, resolution, monitor ratio and letterbox setting before racing.

## Comparing the renderer and FPS limiter

Start with **F3DEX3** and **Original** timing. Repeat the drive with **Unlocked** timing. For a graphics issue, keep the limiter fixed and switch the renderer to **Original**. Record both settings each time. The [renderer and timing notes](CHANGELOG.md#renderer-and-frame-limiter) explain the differences.

Watch the countdown, car movement on turns, rain, collisions and transitions after the finish. A clip showing both the race clock and the FPS counter helps us tell uneven motion from a change in game speed.

## Drives worth repeating

| Where | What to watch for |
| --- | --- |
| San Francisco | Drive the hills in daylight and at night. Watch the houses as you approach, then check busy intersections and the tunnel entrance. |
| Redwood Forest | Try first person on the approach. Look for a jump as the full trees take over, slow turns, abrupt palm fades and a line across the beach horizon. |
| Death Valley | Compare the train and traffic in daylight and storm conditions. Note the first landmark where motion becomes uneven. |
| Golden Gate Park | Change the sky in the garage, start a race, pause, restart and pause again. Check the sky, lighting and pause options. |
| Iowa | At night, try the curves and the grass. Check for headlight jitter and abrupt changes in beam shape. |
| Any course | Switch letterbox settings from pause. Check the moon, HUD edges and split-screen divider. Report both requested and actual settings if the game changes the layout. |

All 14 courses need playtesting. Change one setting at a time where possible. A matching drive in clear weather or with Roadkill off is a helpful comparison. Include the actual interval and mention whether you saw animals or rain.
