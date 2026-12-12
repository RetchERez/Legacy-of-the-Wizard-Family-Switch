# Legacy of the Wizard: Quick Swap v1.0

By **RetchERezzed**.

A standalone quality-of-life ROM hack for the NES USA release. Switch between all five playable family members during dungeon exploration without returning home just to change characters.

## Download

[Quick Swap v1.0 (IPS + Readme.txt)](Releases/Legacy_of_the_Wizard_Quick_Swap_v1.0.zip)

Apply the IPS to a clean, headered Legacy of the Wizard (USA) ROM using an IPS patcher. No ROM is included.

- Original CRC32: `8E87B159`
- Patched CRC32: `371237BF`

## Controls

- Hold SELECT and press A: next character.
- Hold SELECT and press B: previous character.
- Release A and B for about 50 ms before pressing again. Holding a button does not repeat.
- Tap and release SELECT: original equipment selection.

Cycle: Xemn, Meyna, Roas, Lyll, Pochi. Switching is permitted on stable ground and restricted during certain actions and boss encounters.

## Features

- Shared health, magic, gold, keys and item inventory.
- Individual legal equipment preferences during the current session.
- Original character statistics, abilities, equipment restrictions, dungeon, graphics, music and password format.
- Corrected crown guardian progression when crowns are equipped.

## Compatibility

Tested separately with Sorcerer Mode v1.0 by 8-bit fan and [Item Randomizer v0.01](https://romhackplaza.org/romhacks/legacy-of-the-wizard-item-randomizer-nes-nes/) by clymax. Apply Quick Swap first, then **one** optional patch. Do not combine both optional patches. See [Readme.txt](Readme.txt) for exact checksums, compatibility scope and credits.

## Build and QA

Python 3; provide your own verified original ROM.

```sh
python Source/build.py /path/to/original.nes build
```

Expected patched CRC32: `371237BF`. Mesen 2.2.1 and the FCEUX Libretro core passed targeted switching, inventory, password, boss and ending tests, plus a continuous early-game route with 19 matching checkpoints. Full uninterrupted campaign and desktop FCEUX GUI testing remain unverified. Boss victories used controlled entry fixtures.

## Credits

Special thanks to Lord Tom (Thomas Seufert) for the [complete annotated disassembly](https://www.romhacking.net/documents/934/). Additional technical references: [Data Crystal](https://datacrystal.tcrf.net/wiki/Legacy_of_the_Wizard).

No original ROMs, emulators or third-party patch binaries are distributed.
