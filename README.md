# Legacy of the Wizard: Quick Swap v1.0

**By RetchERezzed**

Quick Swap is a standalone quality-of-life ROM hack for Legacy of the Wizard (NES). Switch between all five playable family members during exploration without returning home just to change characters.

![Quick Swap gameplay: Xemn, Meyna, Roas, Lyll, Pochi, and back to Xemn](Media/Quick_Swap_v1.0.gif)

## Download

**[Quick Swap v1.0 (IPS patch and Readme.txt)](Releases/Legacy_of_the_Wizard_Quick_Swap_v1.0.zip)**

Apply the included IPS to a clean, headered Legacy of the Wizard (USA).nes using an IPS patcher such as [Floating IPS](https://github.com/Alcaro/Flips). Start a new game or enter a native password. Do not reuse emulator save states from the unmodified ROM.

| Checksum | CRC32 |
|---|---|
| Original ROM, including header | `8E87B159` |
| Original ROM, excluding header | `F181C021` |
| Quick Swap v1.0 patched ROM | `371237BF` |

## Controls

| Input | Action |
|---|---|
| Hold SELECT + press A | Next character |
| Hold SELECT + press B | Previous character |
| Tap and release SELECT | Original equipment selection |

One switch per press. Release both A and B for at least three gameplay input polls (about 50 ms) before pressing again. SELECT may remain held. Holding a button does not repeat. Simultaneous A+B is ignored.

Switch on stable ground. Switching is intentionally disabled while airborne, climbing, moving blocks, while projectiles are active, and during boss encounters. The original final-boss character requirement is retained.

## Features

- Switch among Xemn, Meyna, Roas, Lyll and Pochi in either direction.
- Shared health, magic, gold, keys and item inventory. Switching preserves position and dungeon state.
- Each character remembers legal equipment preferences during the current session. First use automatically selects compatible owned gear; unavailable slots remain empty.
- Original character statistics, abilities, equipment restrictions, dungeon layouts, graphics, music and password format.
- Corrected guardian selection when crowns are equipped rather than stored.

## Screenshots

| Xemn | Meyna | Roas |
|---|---|---|
| ![Xemn](Media/01_Xemn.png) | ![Meyna](Media/02_Meyna.png) | ![Roas](Media/03_Roas.png) |

| Lyll | Pochi |
|---|---|
| ![Lyll](Media/04_Lyll.png) | ![Pochi](Media/05_Pochi.png) |

The corrected GIF and screenshots were captured from the actual v1.0 ROM with controller inputs in the FCEUX Libretro core. The GIF is 512 × 480, with every other native frame sampled at 15 FPS playback timing; identical frames are coalesced without changing their duration. The corrected capture keeps all characters visible and HP/MP at 99.

## Compatibility

Apply Quick Swap first, followed by **one** of these optional patches:

- Sorcerer Mode v1.0 by 8-bit fan / 8.bit.fan / butz. Recommended for free normal attacks while retaining the native special-equipment magic routine. Combined CRC32: `CE57684D`.
- [Item Randomizer v0.01](https://romhackplaza.org/romhacks/legacy-of-the-wizard-item-randomizer-nes-nes/) by clymax. Combined CRC32: `3C99CCD2`. May also affect magic-consuming equipment.

Both exact versions passed byte-level compatibility and targeted switching and normal-attack gameplay tests. Do not combine the two optional patches. Neither is bundled. See [Readme.txt](Readme.txt) for full details.

## Reproducible build

Requires Python 3 and your own clean USA ROM. No additional assembler is required.

```sh
python Source/build.py /path/to/original.nes build
python Source/verify.py /path/to/original.nes
```

The source assembles the new switching engine and emits the exact release IPS. See [Tests](Tests/README.md) and [checksums](SHA256SUMS.txt).

## Testing

Mesen 2.2.1 and the independent FCEUX Libretro core were tested. Targeted tests cover switching, input filtering, inventory conservation, consumables, death/Continue, passwords, crown progression, both optional patches, five boss victories and the original ending. A 5,886-frame continuous early-game replay matched at 19 checkpoints across both emulators.

Boss victories used controlled entry fixtures followed by controller-driven combat. A full uninterrupted campaign, desktop FCEUX GUI and all special-equipment interactions with optional patches remain unverified. See the detailed readme for limits.

## Credits

ROM hack: **RetchERezzed**.

Special thanks to **Lord Tom (Thomas Seufert)** for his complete annotated Legacy of the Wizard disassembly:

- [Original GitHub project](https://github.com/seufet/Legacy-of-the-Wizard-Disassembly)
- [ROMhacking.net disassembly documentation](https://www.romhacking.net/documents/934/)

Additional thanks to 8-bit fan, clymax, Data Crystal, and the NES ROM hacking community.

No original ROMs, emulator binaries, full disassembly or third-party patches are distributed.

---

Unofficial fan project. Ownership, reuse and warranty: [legal notice](LEGAL.md)
