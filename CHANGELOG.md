# Cruis’n USA Deluxe · Preview notes

**v0.9.0 Public Preview · Z07 · In testing**

[Project home](README.md) · [Testing guide](TESTING.md) · [Report a bug](https://github.com/panoramicgreen/Cruisn-USA-Deluxe/issues/new/choose)

Start a race, let the attract loop run, or drive all the way to Washington, D.C. Each part of that trip has something from the arcade machine that was missing or changed on Nintendo 64. These notes cover the restorations and additions in the first Deluxe preview. Expect bugs and unfinished features.

## Back from the arcade

### Before the race

- **Attract mode.** The Midway and Ultra 64 presentation, animated Cruis’n USA logo, driving demos, four-car showcase and Hot Times boards return. Eight demo routes use scripted camera changes and timed audio cues. Hot Times keeps the N64 pan and zoom. Choose Arcade, N64 or Mixed on either memory profile.
- **Course select.** Arcade course cards, lettering and menu artwork have been adapted to the N64 layout. **Washington, D.C. is the exception.** We created that course card for Deluxe to match the arcade set, pairing our illustration of the Capitol with a sky from the arcade game.
- **Transmission select.** Look closely at the manual shifter for the original **XL POWERSHAFT** label.
- **Starting grid.** The animated flag starter and the arcade **READY, SET, GO** lettering are back.

### Arcade music and higher-quality sound

**Choose your soundtrack.** In **Music Setup**, select **Arcade** for the arcade recordings or **N64** to keep the original Nintendo 64 music. **Music Playlist** in Extras controls which station each course starts on.

- **Music.** Seven distinct arcade tracks fill eight radio positions. Deluxe also restores the arcade music for the start screen, map, race preparation and initials entry.
- **Voices and effects.** The patcher converts higher-quality audio directly from your arcade ZIP. The main sound bank includes 14 arcade voice clips and 54 sound effects. Listen for the San Francisco announcement. The attract sequence and White House finale also have their own arcade audio.

### During the drive

- **Arcade HUD.** The speedometer, tachometer, gear display, radar, position numbers, time and elapsed-time artwork use the arcade designs. The Nintendo 64 HUD remains available.
- **Roadkill.** Cows and deer return with animated poses, impact effects and debris. Choose the animal type, stages, chance and interval, or turn encounters off.
- **Vehicle details.** Arcade vehicle models and paint schemes inform the expanded garage. The G-Truck option includes the arcade-derived mudflap emblem. Ordinary traffic trucks keep their stock appearance.

### Details along the route

| Where to look | What to look for |
| --- | --- |
| Golden Gate Park | The Corn Pops billboard returns. Deluxe adds lights above the sign for evening and night drives. |
| Redwood Forest and Beverly Hills | On 8 MB, the Redwood finish can reveal the Beverly Hills entrance ahead. The entrance options include N64 and Arcade designs, with illuminated lettering at night. |
| Death Valley | The radioactive barrels have their trefoil markings facing approaching traffic. |
| Iowa | The N64 grass textures have been recolored to match the arcade palette. |
| Washington, D.C. | The money tunnel has its original arcade bill artwork back, including the smoking portrait. |

### Across the finish line

The arcade trophy presenter returns with her six-frame animation. Finish the tour for the White House rooftop celebration, complete with the presidential seal, title cards, presidential pickup, animated hot tub, water, cast, camera moves, dialogue, sound effects, music and closing wipe. The ending can show the pickup before you unlock it as a playable vehicle.

## Beta and cut content

**The woman walking on the beach.** Look to the right as you approach the Redwood Forest finish, then watch the beach again at the start of Beverly Hills.

Clues in the game data led us to believe she was intended for both Redwood Forest and Beverly Hills. We even found a reduced version of her model tucked away in the retail N64 ROM, with all seven walking poses intact. The N64 images are just 26–27 pixels tall. For Deluxe we used the original arcade artwork, which stands 68–70 pixels tall.

We couldn’t recover her exact route. We chose her starting point and path by eye on each stretch of shoreline and set the pace of her steps ourselves.

**Hay bales.** The **Cut Content: Haybales** option puts an unused N64 object back into play as an obstacle in place of the animals. Try it on Iowa or Indiana. The collision check follows the shape of the bale.

The patcher recovers these elements from the two supported games. You don’t need a separate beta ROM.

## New in Deluxe

- **An expanded garage.** Drive traffic vehicles including the Tour Bus, Pickup, G-Truck, Muscle Car, Caravan, Mustang, District Bus and Fire Engine. The ’71 Tailgater and ’92 Road Tripper are custom additions. The playable presidential pickup is an 8 MB reward for upgrading the other vehicles on the same save.
- **A quiet moment at Redwood.** Look for the fisherman and his parked truck on the beach near the finish. This cameo was created for Deluxe.
- **Sky and weather on 8 MB.** Choose a fixed sky or Day Cycle. Sunset, Moonlit, Starry Night and storm settings change the feel of the drive. Options include native and 2× sky artwork, rain, lightning in selected storms, vehicle headlights and object lighting. Watch for illuminated streetlights, signs, windows and D.C. landmarks.
- **Display.** Choose 4:3, 16:9 or 21:9 with a wider view of the road, plus Off, Wide or Cinema letterboxing. Options include horizontal and vertical two-player layouts, HUD placement, texture filtering, scenery fade and draw distance. Standard resolution is available on 4 MB. The Expansion Pak adds Medium and High. Some combinations fall back to a supported layout.
- **Controls and pacing.** Try the Rumble Pak controls, D-pad steering options, race timer settings, FPS counter, Original or Unlocked frame limiter and the F3DEX3 renderer. Restart Race is available in the pause menu on both 4 MB and 8 MB.

## Course optimization progress

We’re tuning all 14 courses individually. Busy city blocks, tight forest turns and long desert sightlines put different demands on the N64.

| Course | Progress in this preview | What still needs attention |
| --- | --- | --- |
| **San Francisco** | **Main optimization pass in place.** The game reuses drawing work for streets and houses and switches between near and distant building detail. This reduces the work needed to draw the hills and rows of houses. | Check heavy traffic, collisions, night lighting and split-screen performance on more hardware. |
| **Redwood Forest** | **In progress.** The forest is visible on the approach, with distant trees blending into the full scenery. Default distance and fades return to retail behavior inside the forest and through the finish. | Watch the first-person approach, frame drops in turns, tree and palm fades, the beach horizon and storm lighting. |
| **Death Valley** | **In progress.** The first pass covers frame pacing, drawing the scenery, traffic and the train. | Further work on the full route, particularly night and storm performance with traffic and Roadkill active. |
| **Other 11 courses** | Shared improvements and some local fixes are already in place. | Each still needs its own optimization and testing pass. |

The remaining courses are Golden Gate Park, US 101, Beverly Hills, LA Freeway, Arizona, Grand Canyon, Iowa, Chicago, Indiana, Appalachia and Washington, D.C.

Performance varies with memory, vehicle, camera, weather and display settings. Testing on original hardware, FPGA consoles and emulators is ongoing. [Tell us where the frame rate drops or scenery appears abruptly.](TESTING.md#reporting-a-problem)

## Patcher and compatibility

- The offline Windows x64 patcher checks a US Nintendo 64 revision 1.2 cartridge dump and a Cruis’n USA 4.5 arcade ZIP, then verifies the resulting 64 MiB ROM. PAL and other revisions are unsupported.
- The silent opening splash runs for six seconds and the PanoramicGreen logo for two. A fresh Start press skips each screen. The version card waits for Start.
- The arcade-derived Beverly Hills lettering and G-Truck emblem differ slightly from early Deluxe prototypes.
