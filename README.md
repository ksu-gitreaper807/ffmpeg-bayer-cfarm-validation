# FFmpeg Bayer-to-gray: compile-farm validation

**Research prototype, not an FFmpeg patch.** This repository builds the unmodified FFmpeg revision `05c674c9132eb13e65e3fb6e9b4cf1cad1219fd5` and standalone experiments on the machine where you run it. It does not install system packages or alter an existing FFmpeg checkout. It creates `ffmpeg/`, a fresh `build-*/` directory and `results-*/` in this repository. Internet access is required once to fetch the pinned public FFmpeg revision.

## Run

From a Linux cfarm machine with `git`, `make`, `python3`, a C compiler, `tar` and standard shell tools:

```sh
git clone https://github.com/ksu-gitreaper807/ffmpeg-bayer-cfarm-validation.git
cd ffmpeg-bayer-cfarm-validation
BAYER_JOBS=2 ./run.sh
```

Use `BAYER_SKIP_BENCH=1 BAYER_JOBS=2 ./run.sh` for correctness without benchmarking. On an AVX-512 candidate, use `BAYER_REQUIRE_AVX512=1 BAYER_JOBS=2 ./run.sh` to fail if the AVX-512 route cannot be exercised. Set `CC=clang` or `CC=gcc` if needed. On shared machines, follow farm policy and keep the job count modest. If NASM/YASM is missing on x86, the script builds with FFmpeg external x86 assembly disabled and explicitly records that fact; do not compare those baseline timings to an optimized FFmpeg build.

At exit, including on failure, the script prints a `bayer-results-*.tar.gz` path. Copy that archive to your own computer, for example **from your computer**:

```sh
scp YOUR_CFARM_USER@cfarm151.cfarm.net:~/ffmpeg-bayer-cfarm-validation/bayer-results-*.tar.gz .
```

For a non-default SSH port, add `-P PORT` to `scp` or use your SSH config. Please inspect the archive before sharing: `machine.txt` includes `uname`, CPU details from `/proc/cpuinfo`, compiler version and page size. The test inputs are generated; no personal images are read.

## What it tests

- Runtime dispatch from an unscaled, full-frame, default-settings 8-bit Bayer to GRAY8 into x86 AVX2 or ARM64 NEON where the CPU and OS support it. For unsupported dimensions, conversion settings, partial slices or CPU features it uses the unchanged `sws_scale` reference. This is a standalone wrapper and is not a drop-in FFmpeg API.
- 288 configurations / five changing frames each, all four 8-bit Bayer patterns, vector-boundary sizes, flipped input and forced CPU-feature fallback, with every output byte compared against the same-target reference. A separate routing test covers selected odd sizes, resize, custom colorspace settings, slice calls and unsupported formats.
- Protected memory pages around rows, 60 frame-by-frame comparisons with the prior 32-row strip and scalar-fused prototypes, eight independent threads, and SHA-256 comparisons of 32 deterministic outputs with recorded x86 reference values. A cross-target hash mismatch is reported, but investigate the same-target comparisons before attributing it to the prototype.
- Three upstream `libswscale` FATE tests run against the unmodified FFmpeg build. They **do not** exercise this standalone prototype. The matrix and other diagnostics exercise the prototype.
- On x86, it builds the experimental AVX-512 implementation separately. It selects it only if FFmpeg detects the necessary CPU **and OS** features. If unavailable it reports `SKIP`, not a pass. If available, it verifies the route executes, runs byte comparisons, protected-row checks and previous-prototype comparisons, and includes it in the benchmark. This code has not previously been executed on AVX-512 hardware.
- Optional randomized, separate-process single-core benchmark (five trials, warmups, CPU time) of the original reference vs selected SIMD paths. On machines without an optimized path, `auto` is just the original converter. Use a quiet machine and report CPU flags, build configuration, ranges and contention. Do not treat QEMU timings or shared-machine results as universal performance.

Our implementation covers **AVX2 and ARM64 NEON**. AVX-512 is an unvalidated experiment; PPC, RISC-V, LoongArch and other architectures currently use the existing FFmpeg path. No GPU implementation is included. Correctness on the selected cases does not establish correctness for every FFmpeg format, API or setting.

## Suggested machines (check current farm status)

See [the current compile-farm machine list](https://portal.cfarm.net/machines/list/) for uptime, host restrictions and SSH ports. Availability and the CPU features exposed by virtual machines can change. The script uses runtime detection; it does not force unsupported instructions.

| Host | Why | SSH port |
|---|---|---:|
| `cfarm151.cfarm.net` | Cascade Lake x86-64 VM: **candidate** for AVX-512; verify guest CPU flags and `avx512-probe.log`. | 22 |
| `cfarm121.cfarm.net` | POWER10, **big-endian** ppc64 VM; tests original-converter fallback on a real POWER host. | 22 |
| `cfarm29.cfarm.net` | POWER9 little-endian machine; additional fallback/endian comparison. | 22 |
| `cfarm95.cfarm.net` | RISC-V board, listed with RVV; our converter currently uses fallback, not RVV. | 22 |
| `cfarm400.cfarm.net` | LoongArch64; fallback and build portability. | 25465 |
| `cfarm30.cfarm.net` | Additional native ARM64/NEON machine. | 22 |
| `cfarm191.cfarm.net` | s390x Linux VM; additional big-endian fallback/build portability. | 22 |

For `cfarm400`, connect with `ssh -p 25465 YOUR_CFARM_USER@cfarm400.cfarm.net`. These hosts have **not** been accessed or tested by the repository author as part of preparing this package; compiler versions, packages, quotas, and permissions may vary.

## License and provenance

The FFmpeg-derived experimental code is provided under LGPL-2.1-or-later; see `LICENSE`. The upstream source is fetched from the official FFmpeg GitHub mirror at the pinned commit above. The work-in-progress code is separate from any upstream contribution.
