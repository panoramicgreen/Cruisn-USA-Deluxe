# Cruis’n USA Deluxe

**PanoramicGreen · Nintendo 64 · v0.9.0 Public Preview**

Cruis’n USA Deluxe is an unofficial, noncommercial restoration project for the Nintendo 64. It brings arcade details back to the road and adds new ways to play, from a wider view of the Golden Gate Bridge to a nighttime drive through Redwood Forest.

**[Download the Z10a patcher for Windows x64](https://github.com/panoramicgreen/Cruisn-USA-Deluxe/releases/download/v0.9.0-preview-z10/Cruisn-USA-Deluxe-Patcher-v0.9.0-Public-Preview-Z10a.zip)** · [Release notes and known issues](https://github.com/panoramicgreen/Cruisn-USA-Deluxe/releases/tag/v0.9.0-preview-z10)

Z10a fixes a patcher error on some Windows PCs. If you already created a ROM with Z10, you can keep it. The game is identical. Expect bugs and unfinished features. The offline patcher requires your own US Nintendo 64 revision 1.2 dump and arcade 4.5 ZIP.

[Emulator settings](EMULATORS.md) · [LunaProject64 setup](EMULATORS.md#lunaproject64-373) · [BizHawk night lighting workaround](EMULATORS.md#bizhawk-2111) · [Testing guide](TESTING.md) · [Arcade restorations and course progress](CHANGELOG.md) · [Report a bug](https://github.com/panoramicgreen/Cruisn-USA-Deluxe/issues/new/choose) · [Releases](https://github.com/panoramicgreen/Cruisn-USA-Deluxe/releases)

## What’s in Deluxe

- **Back from the arcade.** Dodge cows and deer with Roadkill enabled, then take first place to see the original arcade trophy presenter.
- **Music and sound.** Choose the arcade soundtrack or keep the original N64 music. Deluxe also restores higher-quality voices and sound effects from the arcade machine.
- **Scenery.** Look for restored roadside details and a longer view of the forest on the Redwood approach.
- **Weather and lighting.** Day Cycle and fixed skies, night driving, storms and optional vehicle headlights.
- **Display choices.** Standard, widescreen and ultrawide views, letterboxing and split-screen play. Available resolutions depend on installed memory.
- **Performance.** Choose F3DEX3 or the original renderer. The experimental Unlocked frame limiter allows extra frames during racing and selected screens. [How we kept the race clock in sync and what still needs work.](CHANGELOG.md#renderer-and-frame-limiter)
- **Race options.** Restart Race and Arcade, N64 or Mixed attract modes on both 4 MB and 8 MB systems.

## Help test Deluxe

We’ve given San Francisco its first major optimization pass. Redwood Forest and Death Valley are in progress, and the other 11 courses still need individual work. [See what’s back from the arcade, where to find the beach walker and what’s left to tune.](CHANGELOG.md)

**Caught a freeze on Analogue 3D?** Please keep the original Memory. Emulator save states are helpful too. [Tell us you have one](TESTING.md#reporting-a-problem) so we can arrange a private upload. A separate screenshot or clip is welcome in the issue.

## Building your own copy

The offline Windows x64 patcher needs two files that you have lawfully obtained and are authorized to use.

| Input | Required version |
| --- | --- |
| Nintendo 64 cartridge dump | Unmodified US (NTSC-U) revision 1.2, 8 MiB, in `.z64`, `.v64` or `.n64` format |
| Arcade ZIP | Cruis’n USA 4.5 with all 28 chip files under their original filenames |

PAL and other revisions are unsupported in this preview. You don’t need an earlier Deluxe build or a separate Python installation.

Extract the full Z10a patcher ZIP into a fresh local folder. Run **Start Deluxe Patcher.cmd**, use **Browse…** for both inputs and read the three acknowledgments. If you agree, check each box and select **Create ROM…**. Choose a new `.z64` filename in a separate writable folder.

Leave the console open until the patcher confirms success. Allow 15 minutes or longer. The patcher verifies the finished 64 MiB file locally.

## Project and credits

Created by **PanoramicGreen**. F3DEX3 microcode by **Sauraen**. See the patcher’s bundled notices for additional credits and licenses.

This fan project is unaffiliated with Nintendo and the original rights holders. Keep your patched game for personal use. Do not sell, upload or share it. Please keep game files and links to ROM downloads out of this repository and its issue tracker.
