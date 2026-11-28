#!/bin/bash
set -euo pipefail
target=$1
out=/job/outputs/bayer-gray/narrow-fused
src=/job/work/bayer-narrow-reference-src
opts=(--disable-everything --disable-programs --disable-doc --disable-network --disable-autodetect --enable-swscale --enable-avutil --disable-avcodec --disable-avformat --disable-avfilter --disable-avdevice --disable-swresample)
case "$target" in
 native) cc=gcc; patched=/job/work/bayer-integrated-build; emu=();;
 aarch64) cc=aarch64-linux-gnu-gcc; patched=/job/work/bayer-integrated-aarch64; emu=(qemu-aarch64 -cpu cortex-a72 -L /usr/aarch64-linux-gnu); opts+=(--enable-cross-compile --arch=aarch64 --target-os=linux --cross-prefix=aarch64-linux-gnu- --enable-neon);;
 ppc64be) cc=powerpc64-linux-gnu-gcc; patched=/job/work/bayer-integrated-ppc64be; emu=(qemu-ppc64 -cpu power9 -L /usr/powerpc64-linux-gnu); opts+=(--enable-cross-compile --arch=ppc64 --target-os=linux --cross-prefix=powerpc64-linux-gnu- --cpu=power8);;
 *) exit 2;;
esac
b=/job/work/bayer-narrow-reference-$target
mkdir -p "$b"; cd "$b"
"$src/configure" "${opts[@]}" > "$out/$target-baseline-build.log" 2>&1
make -j4 libswscale/libswscale.a libavutil/libavutil.a >> "$out/$target-baseline-build.log" 2>&1
for side in baseline patched; do
 lib=$b; if [ "$side" = patched ]; then lib=$patched; fi
 "$cc" -O3 -I"$lib" -I"$src" /job/outputs/bayer-gray/integrated/api-probe.c "$lib/libswscale/libswscale.a" "$lib/libavutil/libavutil.a" -lm -pthread -o "$out/api-$target-$side"
 "${emu[@]}" "$out/api-$target-$side" > "$out/$target-$side.bin" 2> "$out/$target-$side-api.log"
done
cmp "$out/$target-baseline.bin" "$out/$target-patched.bin"
echo "$target independently built baseline/patch byte comparison PASS"
wc -c "$out/$target-patched.bin"
sha256sum "$out/$target-patched.bin"
