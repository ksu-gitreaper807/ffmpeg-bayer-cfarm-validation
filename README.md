# Integrated FFmpeg Bayer-to-grayscale performance validation

The shared-SIMD follow-up has [x86/native ARM measurements, integrated platform
checks and reproduction commands](shared-simd-20261128/README.md).
The preceding AVX2/NEON-only revision has [integrated validation
records](integrated-avx2-neon-20261128/README.md). The historical
records below remain pinned to the earlier integration.

Additional [native CFarm prototype results](native-cfarm-20261128/README.md)
cover x86 AVX2/AVX-512, AArch64 NEON and big-endian POWER10. Those runs exercise
the standalone prototype and are separate from the integrated-patch records below.


This branch contains the measured performance results and reproduction tools for [FFmpeg PR #26398](https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/26398).

- **Patched FFmpeg revision:** `ced10288142e42e2a8136644bf3995dfda8f6b6c`.
- **Unchanged baseline:** `7fdb4c23411c8dc0342f19b85a8729cd22afa0dc`.
- Both builds use the same compiler and configure options. Diagnostics call the real FFmpeg APIs.
- [Architecture, constraints, fallbacks and performance tables](ARCHITECTURE.md).
- [Validation report and benchmark table](integrated/validation.md).
- [Full timing data](integrated/bench.json), including all five paired runs, and [recorded logs](integrated/recorded-results/).

The recorded native x86 measurements at 1920x1080 showed **45–61% lower conversion time** across the four Bayer8 patterns using AVX2. These are preliminary synthetic measurements on a busy host; they are not a general FFmpeg speedup claim. AVX-512 execution and native ARM/Cfarm validation of the integrated implementation remain outstanding. Big-endian PPC64 testing exercised the existing fallback.

## Reproduce on a Linux machine

Requires Git, Make, Python 3, a C compiler, and standard shell tools. x86 also requires NASM or YASM so that the unchanged baseline retains its optimized assembly. The script downloads public FFmpeg source, creates build/result directories, and does not install packages.

```sh
git clone --branch performance/integrated-bayer-gray https://github.com/ksu-gitreaper807/ffmpeg-bayer-cfarm-validation.git
cd ffmpeg-bayer-cfarm-validation
BAYER_JOBS=2 ./run.sh
```

First it runs the new Bayer FATE test against the integrated build, the relevant upstream FATE tests against both builds, and a byte-for-byte comparison over 576 frames through legacy and frame APIs. Only then does it run the paired benchmark. Results and a tar.gz archive are written under `integrated/results/`.

Optional settings: `CC=clang`, `BAYER_JOBS=2`, `BAYER_CPU=2`, `BAYER_REPEATS=5`, `BAYER_ITERATIONS=30`, or `BAYER_SKIP_BENCH=1`. Choose a CPU allowed by the machine and follow shared-machine policy. On targets without an implemented fused kernel the comparison exercises the existing converter; a timing difference there does not demonstrate this optimization.

The alpha-blending and other cascade candidates discussed later are separate investigations and are not measured by this branch.
