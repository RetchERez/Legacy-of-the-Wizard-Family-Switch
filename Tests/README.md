# Validation

Build from the clean USA ROM using Source/build.py. Run the included controller-driven Mesen 2.2.1 smoke test with:

    Mesen --testrunner /path/to/build/prototype.nes /path/to/Tests/smoke.lua

Inspect smoke.tsv in the emulator's output directory for errors=0. This test exercises the original start sequence and all ten adjacent forward/backward switches without gameplay RAM writes.

Prior QA also covered input filtering, equipment conservation, native consumables, death and Continue, milestone passwords, crown guardian progression, both optional patch combinations, individual boss victories and the original ending. A 5,886-frame continuous early-game replay matched at 19 checkpoints in Mesen and FCEUX Libretro. See Readme.txt for details and limitations. Boss victories were fixture-based. A complete uninterrupted campaign and the desktop FCEUX GUI remain unverified.

The release ZIP and source build target the same final ROM, CRC32 371237BF. The exact release IPS is in Releases/.
