# Doom DS Plus

Doom DS Plus is a native dual-screen adaptation of **The Ultimate Doom** for the **Anbernic RG DS Plus** running **BananaOS**. It is based on [Crispy Doom 7.0.0](https://github.com/fabiangreffrath/crispy-doom).

<p align="center">
  <img src="assets/showcase/title-screen.png" alt="Doom title screen across both displays" width="31%">
  <img src="assets/showcase/gameplay-exploration.png" alt="Doom DS Plus gameplay with the lower-screen automap and status bar" width="31%">
  <img src="assets/showcase/gameplay-combat.png" alt="Doom DS Plus combat with the lower-screen automap and status bar" width="31%">
</p>

## Features

- Full-screen gameplay on the upper display.
- Permanent player-following automap on the lower display.
- Original Doom status bar, face, keys, health, armor and ammo on the lower display.
- Large `PREV` and `NEXT` touch buttons for weapon selection.
- Original Doom logo on the lower display outside gameplay.
- Nintendo-labelled controls tailored to the RG DS Plus.
- Configurable gameplay buttons, including optional quick save and quick load bindings.
- Combined dual-screen PNG screenshots.
- Clean exit back to BananaOS and detailed runtime logging.
- No use of the phantom right-stick axes reported by the BananaOS input driver.

Version 1.0.0 was tested on physical RG DS Plus hardware with BananaOS 0.6.0.1.

## Development Note

Doom DS Plus was created by a non-programmer using AI-assisted development. All Doom DS Plus-specific code changes, build scripts and documentation were generated with AI under the maintainer's direction and iteratively validated through hands-on testing on physical RG DS Plus hardware.

## Installation

1. Download `Doom-DS-Plus-1.0.0.zip` from the [Releases](../../releases) page.
2. Extract it into the BananaOS Ports directory on the SD card.
3. Copy a legally owned `DOOM.WAD` to:

   ```text
   doomdsplus/wad/doom.wad
   ```

4. Launch **The Ultimate Doom** from Ports.

The WAD is proprietary and is not included in this repository or any release archive.

## Controls

| Input | Action |
|---|---|
| Left stick up/down | Move forward/backward |
| Left stick left/right | Smooth turning |
| D-pad up/down | Move forward/backward |
| D-pad left/right | Strafe |
| X | Fire |
| A | Use / confirm |
| B | Run while held / cancel |
| L2 / R2 | Fast turn left/right |
| Select | Cycle lower-map zoom |
| Start | Open or close the menu |
| Touch `PREV` / `NEXT` | Select the previous/next owned weapon |
| F + Select | Save one combined `640x960` screenshot |
| F + Start | Exit to BananaOS |

Gameplay bindings for X/Y/A/B, L1/R1 and L2/R2 can be changed under **Options > Controls**. Start, Select, F, the D-pad and the left stick remain protected.

## User files

- Saves: `doomdsplus/saves/`
- Screenshots: `doomdsplus/screenshots/`
- Latest log: `doomdsplus/doomdsplus.log`
- Previous log: `doomdsplus/doomdsplus.previous.log`

## Source and building

The project is distributed as a patch set against Crispy Doom commit [`84fa41b`](https://github.com/fabiangreffrath/crispy-doom/commit/84fa41b790488b7e0e2e8a5f56c4c462fbaddada). See [BUILDING.md](BUILDING.md) for the source layout and build requirements.

The release page also provides a corresponding source archive containing the exact upstream snapshot, all Doom DS Plus patches, the patch application script and the GPL license.

## Acknowledgements

- [Crispy Doom](https://github.com/fabiangreffrath/crispy-doom) by Fabian Greffrath and contributors — the direct upstream source port.
- [Chocolate Doom](https://github.com/chocolate-doom/chocolate-doom) contributors — the upstream engine foundation.
- [id Software](https://github.com/id-Software/DOOM) — the original Doom engine and source release.
- [SDL](https://github.com/libsdl-org/SDL) and [SDL_mixer](https://github.com/libsdl-org/SDL_mixer) contributors — platform, input, video and audio libraries.

## License

Crispy Doom and the Doom DS Plus modifications are distributed under **GPL-2.0-or-later**. See [LICENSE.md](LICENSE.md).

Doom is a trademark of id Software/Bethesda Softworks. This is an unofficial community project and does not distribute proprietary Doom game data.
