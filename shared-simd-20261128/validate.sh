#!/bin/bash
set -euo pipefail
target=$1
out=/job/outputs/bayer-gray/middle-ground
src=/job/work/bayer-gray-prototype
case "$target" in
 native) b=/job/work/bayer-integrated-build; cc=gcc; emu=();;
 aarch64) b=/job/work/bayer-integrated-aarch64; cc=aarch64-linux-gnu-gcc; emu=(qemu-aarch64 -cpu cortex-a72 -L /usr/aarch64-linux-gnu);;
 ppc64be) b=/job/work/bayer-integrated-ppc64be; cc=powerpc64-linux-gnu-gcc; emu=(qemu-ppc64 -cpu power9 -L /usr/powerpc64-linux-gnu);;
 asan) b=/job/work/bayer-integrated-asan; cc=clang; emu=();;
 *) exit 2;;
esac
cd "$b"
make -j4 libswscale/tests/bayer_gray tests/checkasm/checkasm > "$out/integrated-$target-build.log" 2>&1
export ASAN_OPTIONS=detect_leaks=1:halt_on_error=1 UBSAN_OPTIONS=halt_on_error=1
make -j3 fate-sws-bayer-gray fate-sws-range-convert fate-sws-unscaled-threaded fate-sws-pixdesc-query fate-sws-floatimg-cmp TARGET_EXEC="${emu[*]}" > "$out/integrated-$target-fate.log" 2>&1
"${emu[@]}" ./tests/checkasm/checkasm --test=sw_scale > "$out/integrated-$target-checkasm.log" 2>&1
extra=()
if [ "$target" = asan ]; then extra=(-fsanitize=address,undefined -fno-omit-frame-pointer); fi
"$cc" -O3 -g "${extra[@]}" -I"$b" -I"$src" "$out/threads.c" "$b/libswscale/libswscale.a" "$b/libavutil/libavutil.a" -lm -pthread -o "$out/threads-$target"
"${emu[@]}" "$out/threads-$target" > "$out/integrated-$target-threads.log" 2>&1
if [ "$target" != ppc64be ]; then
 "$cc" -O3 -g "${extra[@]}" -I"$b" -I"$src" /job/outputs/bayer-gray/integrated/guard.c "$b/libswscale/libswscale.a" "$b/libavutil/libavutil.a" -lm -pthread -o "$out/api-guard-$target"
 "${emu[@]}" "$out/api-guard-$target" > "$out/integrated-$target-guard.log" 2>&1
fi
if [ "$target" != asan ]; then
 "$cc" -O3 -I"$b" -I"$src" /job/outputs/bayer-gray/integrated/api-probe.c "$b/libswscale/libswscale.a" "$b/libavutil/libavutil.a" -lm -pthread -o "$out/api-$target"
 "${emu[@]}" "$out/api-$target" > "$out/integrated-$target.bin" 2> "$out/integrated-$target-api.log"
 cmp "$out/integrated-$target.bin" /job/outputs/bayer-gray/narrow-fused/"$target"-patched.bin
 cmp "$out/integrated-$target.bin" /job/outputs/bayer-gray/narrow-fused/"$target"-baseline.bin
 sha256sum "$out/integrated-$target.bin" > "$out/integrated-$target-cmp.log"
 wc -c "$out/integrated-$target.bin" >> "$out/integrated-$target-cmp.log"
 rm "$out/integrated-$target.bin"
fi
if [ "$target" = asan ]; then
 echo "$target integrated FATE, checkasm, threads and protected rows PASS"
else
 echo "$target integrated FATE, checkasm, threads and same-target byte comparisons PASS"
fi
