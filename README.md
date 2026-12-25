# Cruis’n USA Deluxe

**PanoramicGreen · Nintendo 64 · v0.9.0 Public Preview**

Cruis’n USA Deluxe is an unofficial, noncommercial restoration project for the Nintendo 64. It brings arcade details back to the road and adds new ways to play, from a wider view of the Golden Gate Bridge to a nighttime drive through Redwood Forest.

**Status — testing build Z07.** Expect bugs and unfinished features. This repository contains project information and testing instructions. No public download has been posted yet.

[Testing guide](TESTING.md) · [What’s changed](CHANGELOG.md) · [Report a bug](https://github.com/panoramicgreen/Cruisn-USA-Deluxe/issues/new/choose) · [Releases](https://github.com/panoramicgreen/Cruisn-USA-Deluxe/releases)

## What’s in Deluxe

- **Scenery and sound.** Restored arcade details and audio, with a longer view of the forest on the Redwood approach.
- **Weather and lighting.** Day Cycle and fixed skies, night driving, storms and optional vehicle headlights.
- **Display choices.** Standard, widescreen and ultrawide views, letterboxing and split-screen play. Available resolutions depend on installed memory.
- **Race options.** Restart Race and Arcade, N64 or Mixed attract modes on both 4 MB and 8 MB systems.

## Building your own copy

The offline Windows x64 patcher needs two files that you have lawfully obtained and are authorized to use.

| Input | Required version |
| --- | --- |
| Nintendo 64 cartridge dump | Unmodified US (NTSC-U) revision 1.2, 8 MiB, in `.z64`, `.v64` or `.n64` format |
| Arcade ZIP | Cruis’n USA 4.5 with all 28 chip files under their original filenames |

PAL and other revisions are unsupported in this preview. You don’t need an earlier Deluxe build or a separate Python installation.

If you have a test package, extract the entire ZIP into a fresh local folder. Run **Start Deluxe Patcher.cmd**, use **Browse…** for both inputs and read the three acknowledgments. If you agree, check each box and select **Create ROM…**. Choose a new `.z64` filename in a separate writable folder.

Leave the console open until the patcher confirms success. Allow 15 minutes or longer. The patcher verifies the finished 64 MiB file locally.

## Project and credits

Created by **PanoramicGreen**. F3DEX3 microcode by **Sauraen**. See the patcher’s bundled notices for additional credits and licenses.

This fan project is unaffiliated with Nintendo and the original rights holders. Keep your patched game for personal use. Do not sell, upload or share it. Please keep game files and links to ROM downloads out of this repository and its issue tracker.
