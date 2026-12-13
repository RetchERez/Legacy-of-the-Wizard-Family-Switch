#!/usr/bin/env python3
"""Rebuild and independently verify the exact public IPS and ZIP."""
from pathlib import Path
from hashlib import sha256
import sys, zipfile, zlib
from build import build, ips

root = Path(__file__).resolve().parents[1]
name = "Legacy_of_the_Wizard_Quick_Swap_v1.0"
release = root / "Releases"
raw = Path(sys.argv[1]).read_bytes()
assert len(raw) == 196624
assert zlib.crc32(raw) == 0x8E87B159
target, _, _ = build(raw)
assert len(target) == len(raw)
assert zlib.crc32(target) == 0x371237BF
assert sha256(target).hexdigest() == "defe41874327a7ace241ea06a4455e94f79de3801e73a6b3470bce4184eb08d4"
assert target[:16] == raw[:16] and target[16+0x20000:] == raw[16+0x20000:]
assert sum(a != b for a, b in zip(raw, target)) == 477
published = (release / (name + ".ips")).read_bytes()
assert ips(raw, target) == published
assert sha256(published).hexdigest() == "4aa2cb7b67a89d22d6271a1ff1170c6098f423e2edb0a09359d8e21ce3047647"
# Independent application of standard IPS records, including RLE and final size.
assert published[:5] == b"PATCH"
out = bytearray(raw)
p = 5
while published[p:p+3] != b"EOF":
    offset = int.from_bytes(published[p:p+3], "big")
    length = int.from_bytes(published[p+3:p+5], "big")
    p += 5
    if length:
        payload = published[p:p+length]
        p += length
    else:
        length = int.from_bytes(published[p:p+2], "big")
        payload = published[p+2:p+3] * length
        p += 3
    assert offset+length <= len(out)
    out[offset:offset+length] = payload
p += 3
assert len(published)-p in (0,3)
if len(published)-p == 3:
    assert int.from_bytes(published[p:p+3], "big") == len(out)
assert bytes(out) == target
archive = release / (name+".zip")
assert sha256(archive.read_bytes()).hexdigest() == "8fdf2740e3705ef8d0ab9b2b60764c7f881eb4476db49b0e436a2ad1d59ef350"
with zipfile.ZipFile(archive) as z:
    assert z.testzip() is None
    assert set(z.namelist()) == {name+".ips", "Readme.txt"}
    assert z.read(name+".ips") == published
print("PASS: exact source rebuild, independent IPS application, ROM checksums, ZIP integrity and contents.")
