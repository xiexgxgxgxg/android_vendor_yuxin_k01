# YUXIN K01 vendor files

The source is the MRA58K Android 6.0 backup for s630bw_yuxin_k01, platform mt6737m. Check out at vendor/yuxin/k01. Run ./extract-files.sh /path/to/system.img against the raw ext4 image. SHA256SUMS verifies every extracted file.

Only the light and memtrack HALs and board firmware are enabled for initial bring-up. The remaining legacy modules are archived for dependency checks and require Android 11 adaptation. No per-device partitions or credentials are included.
