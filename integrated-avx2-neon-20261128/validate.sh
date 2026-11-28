#!/bin/bash
set -euo pipefail
target=$1
out=/job/outputs/bayer-gray/narrow-fused
case "$target" in
 native) b=/job/work/bayer-integrated-build; emu=();;
 aarch64) b=/job/work/bayer-integrated-aarch64; emu=(qemu-aarch64 -cpu cortex-a72 -L /usr/aarch64-linux-gnu);;
 ppc64be) b=/job/work/bayer-integrated-ppc64be; emu=(qemu-ppc64 -cpu power9 -L /usr/powerpc64-linux-gnu);;
 asan) b=/job/work/bayer-integrated-asan; emu=();;
 *) exit 2;;
esac
cd "$b"
make -j4 libswscale/tests/bayer_gray tests/checkasm/checkasm > "$out/$target-build.log" 2>&1
export ASAN_OPTIONS=detect_leaks=1:halt_on_error=1 UBSAN_OPTIONS=halt_on_error=1
make -j3 fate-sws-bayer-gray fate-sws-range-convert fate-sws-unscaled-threaded fate-sws-pixdesc-query fate-sws-floatimg-cmp TARGET_EXEC="${emu[*]}" > "$out/$target-fate.log" 2>&1
"${emu[@]}" ./tests/checkasm/checkasm --test=sw_scale > "$out/$target-checkasm.log" 2>&1
echo "$target integrated FATE and checkasm PASS"
