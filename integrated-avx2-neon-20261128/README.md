# Integrated AVX2/NEON-only Bayer grayscale validation

PR: https://code.ffmpeg.org/FFmpeg/FFmpeg/pulls/26398

- Patched revision: `5ee40d5e3c56823cd968550a8fb871df11f01e38`.
- Unchanged master baseline: `67240ca40f83da4a0160cce250bebb6adae4955c`.
- Tested source-tree ID: `b2c240e0119e07d4b62da7162a005213bb45de25`.
- Scope: AVX2/AArch64 NEON fusion for even-sized, unscaled Bayer8 to GRAY8
  under the default settings. No AVX-512 kernel, strip path or odd-edge fix.

## Fresh integrated checks

| Target | Five focused FATE tests | sw_scale checkasm | Independent baseline/patch byte comparison | Protected rows |
|---|---|---|---|---|
| Native x86-64, GCC 12 | PASS | PASS, AVX2 kernel | PASS: 343,327,680 bytes | PASS: 2,016 cases |
| AArch64 QEMU Cortex-A72 | PASS | PASS, NEON kernel | PASS: 343,327,680 bytes | PASS: 2,016 cases |
| Big-endian PPC64 QEMU POWER9 | PASS | PASS, existing implementations | PASS: 343,327,680 bytes | New fused kernel not selected |
| Native x86 Clang ASan/UBSan/leak detection | PASS | PASS | Not repeated under instrumentation | Separate noninstrumented guard test above |

FATE targets: `sws-bayer-gray`, `sws-range-convert`, `sws-unscaled-threaded`,
`sws-pixdesc-query`, and `sws-floatimg-cmp`.
The added matrix covers 13,568 cases / 40,704 frames per execution, CPU flags
enabled and disabled, patterns, tails, signed strides, repeated frames, sliced
input, colorspace setters, threading and conservative flag fallback.

The public-API comparison covers 576 frames across sws_scale,
legacy-initialized sws_scale_frame and the dynamic frame graph, with all four
Bayer patterns and four flag combinations. Both sides use identical compiler
options on each target. Native x86 assembly was enabled.
All three patched streams also had SHA-256:
`05121b0c7033839d33ec19f1ad02f186a0e83869b92b7336ba9ea63f78c18c49`.
The script performed an actual `cmp` per target before recording hashes.

The published Forgejo source tree was checked against the locally tested Git
tree after browser-based patch submission; they were identical.
QEMU timings are not hardware performance measurements.

## Reproduce on native hardware

From this directory, with git, make, Python 3, a C compiler and NASM/YASM on x86:

```sh
BAYER_JOBS=2 bash run.sh
```

For correctness without timing, add `BAYER_SKIP_BENCH=1`.
The portable runner fetches both pinned revisions, builds the libraries with
the same options, runs focused FATE and patched checkasm, compares public-API
output byte-for-byte, and optionally benchmarks. It creates a results archive.
The container-specific `validate.sh` and `compare.sh` record how the local
QEMU/sanitizer checks were run; `recorded-results/` contains their logs.

## Performance and remaining work

No new timing claim is made from this validation rerun. Earlier integrated
x86 measurements are preserved under `../integrated/`; their 45-61% reduction
was synthetic and measured on a busy host, against an assembly-enabled build.

Native CFarm runs in `../native-cfarm-20261128/` exercise the standalone
prototype. They are supporting evidence, not execution of this integrated
revision. The native ARM CFarm improvement was 5-9% on the tested core. Its
larger phone result was on different hardware/build conditions. The CFarm x86
reference lacked NASM/YASM, so its baseline-relative speedups are not suitable
as representative integrated-patch claims.

Native ARM validation of this exact revision, representative application
workloads, and upstream review of implementation style remain pending.
