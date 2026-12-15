#!/bin/bash
set -euo pipefail
src=$(realpath "$1")
cd "$(dirname "$0")"
props=$(debugfs -R 'cat /build.prop' "$src" 2>/dev/null)
for entry in ro.product.device=s630bw_yuxin_k01 ro.build.id=MRA58K ro.board.platform=mt6737m; do
    grep -Fxq "$entry" <<<"$props"
done
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
while read -r file; do
    [[ -z "$file" || "$file" == \#* ]] && continue
    mkdir -p "$tmp/proprietary/$(dirname "$file")"
    debugfs -R "dump /$file $tmp/proprietary/$file" "$src" 2>/dev/null
    test -s "$tmp/proprietary/$file" || { echo "Missing $file" >&2; exit 1; }
done < proprietary-files.txt
if [[ -f SHA256SUMS ]]; then
    (cd "$tmp" && sha256sum -c -) < SHA256SUMS
fi
cp -r "$tmp/proprietary" .

# Isolate Bluetooth from the modem's full legacy NVRAM library.
python3 fixup-bluetooth.py
python3 fixup-radio.py
