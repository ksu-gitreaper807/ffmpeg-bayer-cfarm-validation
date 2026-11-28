#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
bench_root=$PWD
bench_source_root="$bench_root/sources"
bench_build_root="$bench_root/builds"
bench_results="$bench_root/results/$(date -u +%Y%m%d-%H%M%S)-$$"
mkdir -p "$bench_source_root" "$bench_build_root" "$bench_results"
bench_finish() {
    bench_rc=$?
    trap - EXIT
    printf '%s\n' "$bench_rc" > "$bench_results/exit-code.txt"
    tar -czf "$bench_results.tar.gz" -C "$(dirname "$bench_results")" "$(basename "$bench_results")"
    printf '\nResults: %s\nArchive: %s.tar.gz\n' "$bench_results" "$bench_results"
    exit "$bench_rc"
}
trap bench_finish EXIT
exec > >(tee "$bench_results/run.log") 2>&1
bench_cc=${CC:-cc}
for bench_tool in git make python3 tar "$bench_cc"; do command -v "$bench_tool" >/dev/null || { printf 'Missing tool: %s\n' "$bench_tool"; exit 2; }; done
case "$(uname -m)" in
    x86_64|i?86) command -v nasm >/dev/null || command -v yasm >/dev/null || { printf 'Install NASM or YASM before comparing optimized x86 builds.\n'; exit 2; };;
esac
{ date -u; uname -sm; "$bench_cc" --version | head -2; } > "$bench_results/toolchain.txt"
bench_options=(--cc="$bench_cc" --disable-everything --disable-programs --disable-doc --disable-network --disable-autodetect --enable-swscale --enable-avutil --disable-avcodec --disable-avformat --disable-avfilter --disable-avdevice --disable-swresample --enable-debug=3)
for bench_side in base build; do
    bench_revision=67240ca40f83da4a0160cce250bebb6adae4955c
    bench_url=https://github.com/FFmpeg/FFmpeg.git
    if [ "$bench_side" = build ]; then
        bench_revision=5ee40d5e3c56823cd968550a8fb871df11f01e38
        bench_url=https://code.ffmpeg.org/ksu-gitreaper807/FFmpeg.git
    fi
    bench_src="$bench_source_root/$bench_revision"
    if [ ! -d "$bench_src/.git" ]; then
        mkdir -p "$bench_src"
        git -C "$bench_src" init -q
        git -C "$bench_src" fetch --depth=1 "$bench_url" "$bench_revision"
        git -C "$bench_src" checkout -q --detach FETCH_HEAD
    fi
    [ "$(git -C "$bench_src" rev-parse HEAD)" = "$bench_revision" ] || { printf 'Source revision mismatch.\n'; exit 2; }
    [ -z "$(git -C "$bench_src" status --porcelain)" ] || { printf 'Source checkout is modified.\n'; exit 2; }
    bench_build="$bench_build_root/$bench_side"
    mkdir -p "$bench_build"
    (cd "$bench_build" && "$bench_src/configure" "${bench_options[@]}" && make -j"${BAYER_JOBS:-2}" libswscale/libswscale.a libavutil/libavutil.a) > "$bench_results/$bench_side-build.log" 2>&1
    bench_fate=(fate-sws-range-convert fate-sws-unscaled-threaded fate-sws-pixdesc-query fate-sws-floatimg-cmp)
    if [ "$bench_side" = build ]; then bench_fate+=(fate-sws-bayer-gray); fi
    make -C "$bench_build" -j"${BAYER_JOBS:-2}" "${bench_fate[@]}" > "$bench_results/$bench_side-fate.log" 2>&1
    if [ "$bench_side" = build ]; then
        make -C "$bench_build" -j"${BAYER_JOBS:-2}" tests/checkasm/checkasm > "$bench_results/checkasm-build.log" 2>&1
        "$bench_build/tests/checkasm/checkasm" --test=sw_scale > "$bench_results/checkasm.log" 2>&1
    fi
    "$bench_cc" -O3 -I"$bench_build" -I"$bench_src" "$bench_root/api-probe.c" "$bench_build/libswscale/libswscale.a" "$bench_build/libavutil/libavutil.a" -lm -pthread -o "$bench_results/api-$bench_side"
    "$bench_results/api-$bench_side" > "$bench_results/$bench_side-output.bin" 2> "$bench_results/$bench_side-api.log"
done
cmp "$bench_results/base-output.bin" "$bench_results/build-output.bin"
sha256sum "$bench_results/"*-output.bin > "$bench_results/output-hashes.txt"
wc -c "$bench_results/base-output.bin" > "$bench_results/compared-bytes.txt"
# The exact byte comparison has completed; hashes and byte counts remain in the archive.
rm "$bench_results/base-output.bin" "$bench_results/build-output.bin"
if [ "${BAYER_SKIP_BENCH:-0}" != 1 ]; then
    BAYER_RESULTS="$bench_results" python3 "$bench_root/bench.py" | tee "$bench_results/bench-summary.log"
fi
