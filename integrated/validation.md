# Integrated Bayer8 to GRAY8 validation

Published: Forgejo commit `ced10288142e42e2a8136644bf3995dfda8f6b6c` in PR #26398. Git confirmed its entire file tree is identical to the locally tested integration. The published tree was compared with the tested local tree using Git.

Source: local commit `11ab5015555cd5f3f877573c5bde6d08c0bb5894`, based on upstream `7fdb4c2341` (full upstream hash is recorded by Git). This replaces the standalone prototype files in the PR with code called by libswscale.

## Behavior

- Selects AVX2 or AArch64 NEON at context initialization, using FFmpeg CPU flags and configure compiler checks.
- Four Bayer8 patterns to GRAY8; unscaled, even sizes, full frame, bilinear/default settings. Architecture width thresholds and scalar border/tail handling apply.
- Keeps the original cascade for unsupported cases and CPU targets; subsequent settings calls or sliced input disable the fused path.
- Defers RGB frame allocation on eligible contexts. At 1920x1080 this avoids the 6,220,800-byte RGB pixel buffer; converter contexts are retained for fallback.
- AVX-512 compiles and has a checkasm entry, but remains unselected. QEMU max did not expose AVX-512 here, so no AVX-512 execution is claimed.

## Checks completed

| Check | Native x86-64 | AArch64 QEMU | Big-endian PPC64 QEMU |
|---|---|---|---|
| 13,568 API matrix cases / 40,704 frames | Pass, including AVX2 and forced scalar fallback | Pass, including NEON and forced fallback | Pass, existing cascade fallback |
| Unchanged vs integrated build, same target | 576 frames, 343,327,680 bytes identical | Same byte count, identical | Same byte count, identical |
| New Bayer FATE and range-convert / unscaled-threaded / pixdesc-query / floatimg-cmp | Pass | Pass | Pass |
| sw_scale checkasm | 1,728 checks passed | 1,608 checks passed | 188 checks passed |
| Protected rows: both edges, signed strides | 2,016 cases passed | 2,016 cases passed | Not run (new kernel unavailable) |
| ASan/UBSan with leak detection | API matrix, focused FATE and checkasm passed | Not run | Not run |

The matrix covers sizes around vector cutoffs, all four Bayer patterns, seven synthetic input patterns, all source/destination stride signs, repeated frames, sliced-input fallback, a colorspace change after first use, threaded contexts, bitexact/accurate-rounding fallback, and sentinel bytes after output rows. The protected-row test specifically exercises the integrated kernel with inaccessible pages surrounding each row.

The unchanged and integrated output comparison uses sws_scale, legacy sws_scale_frame, and dynamic sws_scale_frame with four scaler flag choices. Each target used matching baseline/patched build options and the same source revision. Native timing results below use only sws_scale; emulation timings are not performance evidence.

## Preliminary x86 performance

Synthetic fixed images, 1920x1080, sws_scale, default bilinear, one thread. GCC 12 in the same Debian toolchain, native x86 SIMD enabled. Five alternating paired runs, 30 timed conversions per case, CPU affinity 2. Medians below. The host had other active work; variability is substantial, so these are preliminary observations rather than a portable speed claim.

| Bayer pattern | Unchanged ms | Integrated AVX2 ms | Time reduction |
|---|---:|---:|---:|
| RGGB | 7.050 | 3.851 | 45.4% |
| BGGR | 7.066 | 3.461 | 51.0% |
| GBRG | 7.981 | 3.098 | 61.2% |
| GRBG | 8.343 | 3.346 | 59.9% |

Full measurements are in `bench.json`; scripts and build/test logs are in this directory.

## Remaining before merge

Native ARM/Cfarm checks must be repeated for the integrated version; previous phone and Cfarm measurements were of the standalone prototype. AVX-512 requires real hardware correctness/performance validation. Review is needed for kernel eligibility, interaction with other API modes, code duplication, and adapting intrinsic implementations to FFmpeg's preferred assembly conventions. This is a WIP contribution and not a claim of exhaustive coverage.
