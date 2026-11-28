#!/bin/bash
set -euo pipefail
here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
out="$here/results-$(date -u +%Y%m%d-%H%M%S)-$$"
mkdir -p "$out"
jobs=${BAYER_JOBS:-2}
cc=${CC:-cc}
uname -a > "$out/machine.txt"
"$cc" --version > "$out/compiler.txt"
for side in previous candidate; do
 src="$here/src-$side"
 build="$here/build-$side"
 if [ ! -f "$src/configure" ]; then
  mkdir -p "$src"
  tar -xf "$here/ffmpeg-source.tar.gz" -C "$src"
  if [ "$side" = candidate ]; then (cd "$src" && git apply "$here/refactor.patch"); fi
 fi
 mkdir -p "$build"
 (
  cd "$build"
  "$src/configure" --cc="$cc" --disable-everything --disable-programs --disable-doc --disable-network --disable-autodetect --enable-swscale --enable-avutil --disable-avcodec --disable-avformat --disable-avfilter --disable-avdevice --disable-swresample
  make -j"$jobs" libswscale/tests/bayer_gray tests/checkasm/checkasm
 ) > "$out/$side-build.log" 2>&1
 cp "$build/ffbuild/config.mak" "$out/$side-config.mak"
 (
  cd "$build"
  make -j"$jobs" fate-sws-bayer-gray fate-sws-range-convert fate-sws-unscaled-threaded fate-sws-pixdesc-query fate-sws-floatimg-cmp
  ./tests/checkasm/checkasm --test=sw_scale
 ) > "$out/$side-fate.log" 2>&1
 "$cc" -O3 -I"$build" -I"$src" "$here/api-probe.c" "$build/libswscale/libswscale.a" "$build/libavutil/libavutil.a" -lm -pthread -o "$out/api-$side"
 "$out/api-$side" > "$out/$side.bin"
done
cmp "$out/previous.bin" "$out/candidate.bin"
sha256sum "$out/previous.bin" "$out/candidate.bin" > "$out/byte-comparison.txt"
wc -c "$out/candidate.bin" >> "$out/byte-comparison.txt"
rm "$out/previous.bin" "$out/candidate.bin"
ln -s api-previous "$out/api-base"
ln -s api-candidate "$out/api-build"
BAYER_RESULTS="$out" BAYER_REPEATS="${BAYER_REPEATS:-7}" BAYER_ITERATIONS="${BAYER_ITERATIONS:-30}" python3 "$here/bench.py" > "$out/performance-summary.txt"
rm "$out"/api-previous "$out"/api-candidate "$out"/api-base "$out"/api-build
tar -czf "$out.tar.gz" -C "$here" "$(basename "$out")"
printf 'PASS. Results archive: %s.tar.gz\n' "$out"
