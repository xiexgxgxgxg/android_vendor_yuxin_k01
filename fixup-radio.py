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

# init transitions to a dedicated SELinux domain. Bionic ignores LD_LIBRARY_PATH
# on this transition, so each object needs a private, non-transitive RUNPATH.
import subprocess
for bits, names in [
    ("lib", "libccci_util libnvram libcustom_nvram libnvram_platform libnvram_sec libmtk_drvb libaed libmrdump libfs_mgr"),
    ("lib64", "libaed libccci_util libmal libmdfx libmrdump librilmtk librilutils mtk-ril"),
]:
    (out / bits).mkdir(exist_ok=True)
    for name in names.split():
        src = Path("proprietary") / bits / (name + ".so")
        dest = out / bits / src.name
        blob = src.read_bytes()
        if hashlib.sha256(blob).hexdigest() != sums[str(src)]:
            raise ValueError(f"Unexpected input for {name}")
        dest.write_bytes(blob)
        subprocess.run(["patchelf", "--set-rpath", f"/vendor/{bits}/k01-radio", dest], check=True)
for name in ("ccci_fsd", "ccci_mdinit", "gsm0710muxd"):
    subprocess.run(["patchelf", "--set-rpath", "/vendor/lib/k01-radio", out / name], check=True)
