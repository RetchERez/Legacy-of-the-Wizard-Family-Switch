Legacy of the Wizard: Quick Swap v1.0
By RetchERezzed

SUMMARY
Switch between all five playable Drasle family members while exploring the original game, without returning home just to change characters. This standalone quality-of-life hack preserves the original dungeon, character statistics, equipment permissions, enemy and boss balance, graphics and music.

FEATURES
- Hold SELECT and press A to switch to the next character.
- Hold SELECT and press B to switch to the previous character.
- One switch per press. Holding either button never repeats. Release both A and B for at least three gameplay input polls (about 50 ms at 60 Hz) before pressing again. SELECT may stay held. Short release glitches and simultaneous A+B are ignored.
- Cycle: Xemn, Meyna, Roas, Lyll, Pochi (wraps in both directions).
- Tap and release SELECT for the original equipment selection.
- Health, magic, gold, keys, position and dungeon state are preserved during switching.
- Each character remembers their equipment preferences during the current session. Only owned, compatible items are restored; first use automatically selects legal owned gear by priority. Empty or unavailable remembered slots remain empty. Visit an inn or home to change equipment.
- Switch on stable ground. Switching is intentionally disabled while airborne, climbing, moving blocks, while projectiles are active, and during boss encounters. Release the action button and try again when safe.
- The original final-boss character requirement is retained. No changes to native passwords.
- Crown guardian selection counts both stored and equipped crowns. This corrects an original-game counting issue that Quick Swap's automatic equipment selection could otherwise expose.

INSTALLATION
Apply the included IPS to a clean, headered Legacy of the Wizard (USA).nes using an IPS patcher such as Floating IPS. Open the patched ROM in your NES emulator. Start a new game or enter an original-game password. Do not load emulator save states created using the unmodified ROM.

ROM CHECKSUMS
Original full file CRC32: 8E87B159
Original headerless CRC32: F181C021
Patched full file CRC32: 371237BF
ROM size: 196624 bytes (including 16-byte header)

COMPATIBILITY WITH OTHER ROM HACKS
Quick Swap can be combined separately with either of the following exact releases:
- Legacy of the Wizard - Sorcerer Mode v1.0 by 8-bit fan / 8.bit.fan / butz (2021-01-11). Recommended for free normal attacks while preserving the native magic-decrement routine for special equipment. Tested IPS CRC32: 836C24A7. Combined ROM CRC32: CE57684D.
- Legacy of the Wizard: Item Randomizer v0.01 by clymax (stable build). Tested IPS CRC32: 45F6C57F. Combined ROM CRC32: 3C99CCD2.
  https://romhackplaza.org/romhacks/legacy-of-the-wizard-item-randomizer-nes-nes/

Apply Quick Swap to the clean headered USA ROM first, then apply ONE of the optional IPS patches to the resulting ROM. Neither optional patch is included here. Either patch order produces identical bytes for each tested pair. Do not apply both optional patches together: 28 written offsets overlap, and 24 have differing values. The two optional patches are not equivalent internally: Sorcerer Mode bypasses the basic projectile magic charge; Item Randomizer v0.01 removes the decrement instruction in the shared magic-use routine, so it can also affect magic-consuming equipment. Other versions and variants are not covered by this test.

Compatibility verification: zero overlapping written ROM offsets between Quick Swap and either optional patch. Both combined ROMs independently passed a controller-driven Mesen 2.2.1 test from the title screen into the original dungeon, all ten forward/backward adjacent character transitions (including wraparound), native character statistics and palette/CHR checks, and a normal projectile attack with magic unchanged at 99. No gameplay RAM writes were used. Full campaign and special-equipment interactions in the combined builds have not been validated; this is compatibility smoke testing, not full campaign certification.

VALIDATION STATUS
Public v1.0 release, December 12, 2026. The ROM is unchanged from the extended exploration QA build (CRC32 371237BF). The IPS was rebuilt from source and independently applied; the resulting ROM is byte-identical to the tested build. The header and CHR data are unchanged. 477 ROM bytes differ from the original.

Tested in Mesen 2.2.1 and the independent FCEUX Libretro core (SVN 1a4f550d). Tests covered all ten adjacent forward/backward character transitions, input hold/release behavior, equipment conservation, native consumable use, death and Continue, five published milestone passwords, crown progression, both optional patch combinations, and ordinary dungeon traversal. All four crown guardians and the Dragon King were defeated using controller-driven combat after controlled entry fixtures; the Dragon King victory reached the original family reunion ending. A continuous 5,886-frame early-game route across three dungeon floors included a native inn transaction and switching among all five characters. The two emulators matched at all 19 recorded checkpoints without gameplay RAM writes or save-state reloads.

Known test limitations: a continuous beginning-to-ending campaign has not been completed. The boss tests were targeted fixture-based victories, not one continuous playthrough. Full desktop FCEUX GUI testing was not performed because Qt5 development dependencies were unavailable; the independent FCEUX Libretro core was tested successfully. Full campaigns and special-equipment interactions with optional third-party patches remain unverified. No known release-blocking defect was identified in the tested scenarios. Please report reproducible issues with emulator/version, ROM checksum, equipped items, location and input sequence.

CREDITS
Original game: Nihon Falcom, Compile and Broderbund.
Special thanks to Lord Tom (Thomas Seufert) for his complete annotated Legacy of the Wizard disassembly (2026), which made the engine research and implementation possible.
https://www.romhacking.net/documents/934/
Original GitHub project: https://github.com/seufet/Legacy-of-the-Wizard-Disassembly
Author's announcement: https://tasvideos.org/Forum/Topics/512?CurrentPage=3&PageSize=25&Sort=CreateTimestamp
Additional technical references: Data Crystal ROM and RAM maps.
https://datacrystal.tcrf.net/wiki/Legacy_of_the_Wizard

Public package contains only the IPS and this readme. No original ROM or emulator is distributed in the public patch archive.
