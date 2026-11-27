#!/usr/bin/env bash
set -Eeuo pipefail
cd "$(dirname "$0")"
ROOT=$PWD
REV=05c674c9132eb13e65e3fb6e9b4cf1cad1219fd5
STAMP=$(date -u +%Y%m%d-%H%M%S)
RESULTS="$ROOT/results-$STAMP-$$"
mkdir -p "$RESULTS"
ARCHIVE="$ROOT/bayer-results-$STAMP-$$.tar.gz"
BUILD_DIR="$ROOT/build-$STAMP-$$"
export BAYER_AVX512_ENABLED=0
finish(){
 rc=$?;trap - EXIT
 printf '%s\n' "$rc" > "$RESULTS/exit-code.txt"
 tar -C "$ROOT" -czf "$ARCHIVE" "$(basename "$RESULTS")" || { printf 'Could not create results archive\n' >&2; return; }
 printf '\nResults archive: %s\n' "$ARCHIVE"
 if [ "$rc" -eq 0 ]; then printf 'Completed successfully.\n'; else printf 'A step failed (exit %s); the archive contains the logs.\n' "$rc"; fi
}
trap finish EXIT
exec > >(tee "$RESULTS/run.log") 2>&1
for tool in git make python3 tar awk; do command -v "$tool" >/dev/null || { printf 'Missing required tool: %s\n' "$tool"; exit 2; }; done
CC=${CC:-cc}
command -v "$CC" >/dev/null || { printf 'Missing compiler: %s\n' "$CC"; exit 2; }
{ date -u;uname -a; "$CC" --version | head -2; getconf PAGESIZE || true; if [ -r /proc/cpuinfo ]; then cat /proc/cpuinfo; fi; } > "$RESULTS/machine.txt"
printf 'Fetching FFmpeg revision %s...\n' "$REV"
if [ ! -d ffmpeg/.git ]; then
 mkdir -p ffmpeg;git -C ffmpeg init -q;git -C ffmpeg remote add origin https://github.com/FFmpeg/FFmpeg.git
fi
if [ "$(git -C ffmpeg remote get-url origin)" != https://github.com/FFmpeg/FFmpeg.git ]; then printf 'Existing ffmpeg origin differs; refusing to modify it.\n';exit 2;fi
if [ -n "$(git -C ffmpeg status --porcelain --untracked-files=no)" ]; then printf 'FFmpeg checkout has tracked modifications; refusing to replace it.\n';exit 2;fi
if ! git -C ffmpeg cat-file -e "$REV^{commit}" 2>/dev/null; then git -C ffmpeg fetch --depth=1 origin "$REV" > "$RESULTS/fetch.log" 2>&1;fi
if [ -n "$(git -C ffmpeg status --porcelain)" ] && [ "$(git -C ffmpeg rev-parse HEAD 2>/dev/null || true)" != "$REV" ]; then printf 'Existing FFmpeg checkout has files; use a clean clone of this repository.\n';exit 2;fi
git -C ffmpeg checkout -q --detach "$REV"
git -C ffmpeg rev-parse HEAD > "$RESULTS/ffmpeg-revision.txt"
opts=(--cc="$CC" --disable-everything --disable-programs --disable-doc --disable-network --disable-autodetect --enable-swscale --enable-avutil --disable-avcodec --disable-avformat --disable-avfilter --disable-avdevice --disable-swresample)
case "$(uname -m)" in x86_64|i?86) if ! command -v nasm >/dev/null && ! command -v yasm >/dev/null; then opts+=(--disable-x86asm);printf 'No NASM/YASM: FFmpeg x86 external assembly disabled; baseline timings may be unrepresentative.\n';fi;; esac
printf 'Configuring FFmpeg...\n'
mkdir -p "$BUILD_DIR"
(cd "$BUILD_DIR" && "$ROOT/ffmpeg/configure" "${opts[@]}" > "$RESULTS/configure.log" 2>&1)
printf 'Building FFmpeg with %s jobs...\n' "${BAYER_JOBS:-2}"
make -C "$BUILD_DIR" -j"${BAYER_JOBS:-2}" libswscale/libswscale.a libavutil/libavutil.a > "$RESULTS/build.log" 2>&1
libs=("$BUILD_DIR/libswscale/libswscale.a" "$BUILD_DIR/libavutil/libavutil.a" -lm -pthread)
compile(){ "$CC" -O3 -g -I"$BUILD_DIR" -Iffmpeg "$@" "${libs[@]}"; }
printf 'Building experimental diagnostics...\n'
compile -o outputs/bayer-gray/dispatch/dispatch work/bayer-gray-prototype/tools/bayer_gray_dispatch.c
for test in routes guard previous threads profile dump; do compile -o "outputs/bayer-gray/dispatch/$test" "outputs/bayer-gray/dispatch/$test.c";done
run_step(){ name=$1;shift;printf '%s...\n' "$name";if "$@" > "$RESULTS/$name.log" 2>&1;then tail -3 "$RESULTS/$name.log";else rc=$?;tail -30 "$RESULTS/$name.log";return "$rc";fi; }
run_step smoke outputs/bayer-gray/dispatch/dispatch 0 130 98 1 13 auto normal
run_step matrix python3 outputs/bayer-gray/dispatch/matrix.py native
run_step routes outputs/bayer-gray/dispatch/routes
run_step guard outputs/bayer-gray/dispatch/guard
run_step previous env BAYER_TILE_ROWS=32 outputs/bayer-gray/dispatch/previous
run_step threads outputs/bayer-gray/dispatch/threads
run_step crosscheck python3 outputs/bayer-gray/dispatch/crosscheck.py
run_step fate make -C "$BUILD_DIR" -j"${BAYER_JOBS:-2}" fate-sws-range-convert fate-sws-unscaled-threaded fate-sws-pixdesc-query
case "$(uname -m)" in
 x86_64|i?86)
  printf 'Compiling optional AVX-512 experiment...\n'
  if compile -DDISPATCH_ENABLE_UNVERIFIED_AVX512 -o outputs/bayer-gray/dispatch/dispatch-avx512 work/bayer-gray-prototype/tools/bayer_gray_dispatch.c > "$RESULTS/avx512-compile.log" 2>&1 &&
     compile -DDISPATCH_ENABLE_UNVERIFIED_AVX512 -o outputs/bayer-gray/dispatch/guard-avx512 outputs/bayer-gray/dispatch/guard.c >> "$RESULTS/avx512-compile.log" 2>&1 &&
     compile -DDISPATCH_ENABLE_UNVERIFIED_AVX512 -o outputs/bayer-gray/dispatch/previous-avx512 outputs/bayer-gray/dispatch/previous.c >> "$RESULTS/avx512-compile.log" 2>&1 &&
     compile -DDISPATCH_ENABLE_UNVERIFIED_AVX512 -o outputs/bayer-gray/dispatch/profile-avx512 outputs/bayer-gray/dispatch/profile.c >> "$RESULTS/avx512-compile.log" 2>&1; then
   run_step avx512-probe outputs/bayer-gray/dispatch/dispatch-avx512 0 130 98 1 13 auto normal
   if grep -Eq 'route=avx512 vectors=[1-9][0-9]*' "$RESULTS/avx512-probe.log"; then
    export BAYER_AVX512_ENABLED=1
    run_step avx512-matrix env BAYER_DISPATCH_BIN=outputs/bayer-gray/dispatch/dispatch-avx512 python3 outputs/bayer-gray/dispatch/matrix.py native
    run_step avx512-guard outputs/bayer-gray/dispatch/guard-avx512
    run_step avx512-previous env BAYER_TILE_ROWS=32 outputs/bayer-gray/dispatch/previous-avx512
   else printf 'SKIP: FFmpeg did not detect executable AVX-512 on this system.\n' | tee "$RESULTS/avx512-skip.log";fi
  else printf 'SKIP: compiler could not build AVX-512; see avx512-compile.log.\n' | tee "$RESULTS/avx512-skip.log";fi
  ;;
 *) printf 'SKIP: AVX-512 applies only to x86.\n' | tee "$RESULTS/avx512-skip.log";;
esac
if [ "${BAYER_REQUIRE_AVX512:-0}" = 1 ] && [ "$BAYER_AVX512_ENABLED" != 1 ]; then printf 'ERROR: AVX-512 required but unavailable or untested.\n'; exit 3; fi
if [ "${BAYER_SKIP_BENCH:-0}" != 1 ]; then run_step benchmark python3 outputs/bayer-gray/dispatch/bench.py;else printf 'Benchmark skipped by BAYER_SKIP_BENCH.\n';fi
printf 'Validation completed.\n'
