#!/usr/bin/env python3
from pathlib import Path

blob = Path("proprietary/lib/libbluetooth_mtk.so").read_bytes()
for old, new in [(b"libnvram.so", b"libbtnvm.so"),
                 (b"service.nvram_init", b"ro.vendor.bt.init")]:
    if blob.count(old + b"\0") != 1 or len(new) > len(old):
        raise ValueError("Unexpected K01 Bluetooth binary")
    blob = blob.replace(old + b"\0", new.ljust(len(old) + 1, b"\0"))
Path("libbluetooth_mtk.so").write_bytes(blob)
