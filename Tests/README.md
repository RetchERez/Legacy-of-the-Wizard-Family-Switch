# Quick Swap validation

Build the ROM using Source/build.py, then run Source/verify.py against the clean original ROM to independently verify the exact release IPS, ZIP, and target hashes.

## Native Mesen tests

Use Mesen 2.2.1 and an absolute path to the patched ROM.

    Mesen --testrunner /path/to/build/prototype.nes /path/to/Tests/smoke.lua
    Mesen --testrunner /path/to/build/prototype.nes /path/to/Tests/hold.lua

Inspect the output TSV files for errors=0, not process exit alone. The smoke test performs ten native adjacent transitions from boot with no gameplay RAM writes. The hold test verifies 23 deliberate input phases and seven transitions, including release filtering, both directions and simultaneous-button rejection.

## Recorded evidence

The results directory includes selected original test logs for switching, input handling, consumable and Continue behavior, equipment conservation, both optional-patch byte checks and the 19-checkpoint continuous exploration run, plus the new corrected media capture summary.

Controlled fixtures were used for the equipment, consumable, Continue and boss-victory tests. The full campaign and desktop FCEUX GUI remain unverified; the independent Libretro core passed targeted testing. Readme.txt documents the exact scope and remaining limitations. No original ROM, emulator binary, save state or third-party patch is distributed.
