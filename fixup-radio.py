#!/usr/bin/env python3
"""Select the v5 port map only for the three MRA58K modem daemons."""
from pathlib import Path
import hashlib

sums = {name: digest for digest, name in (line.split() for line in
        Path("SHA256SUMS").read_text().splitlines())}
out = Path("radio")
out.mkdir(exist_ok=True)
for name in ("ccci_fsd", "ccci_mdinit", "gsm0710muxd"):
    src = Path("proprietary/bin") / name
    blob = src.read_bytes()
    if hashlib.sha256(blob).hexdigest() != sums[str(src)]:
        raise ValueError(f"Unexpected input for {name}")
    paths = [(b"/sys/kernel/ccci/version", b"/vendor/etc/k01-ccci")]
    if name == "ccci_mdinit":
        paths.append((b"service.nvram_init", b"vendor.k01.nvready"))
    for old, new in paths:
        if blob.count(old + b"\0") != 1 or len(new) > len(old):
            raise ValueError(f"Unexpected string table in {name}")
        blob = blob.replace(old + b"\0", new.ljust(len(old) + 1, b"\0"))
    (out / name).write_bytes(blob)
(out / "k01-ccci").write_text("5\n")
