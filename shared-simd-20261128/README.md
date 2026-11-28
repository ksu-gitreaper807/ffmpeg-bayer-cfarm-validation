# Shared SIMD Bayer grayscale refactor — 2026-11-28

Validation of the shared-SIMD follow-up for FFmpeg PR #26398, relative to previous fused revision `5ee40d5e3c56823cd968550a8fb871df11f01e38`. The complete source change is in `refactor.patch`.

## Decision

Keep explicit AVX2/NEON intrinsics, share interpolation and rounding in one template, and ask the compiler to unroll only the two-element row/column loops. Keep scalar borders/tails, CPU dispatch, eligibility and fallback behavior. This met the performance target on the tested x86 and native ARM machines.

The four Bayer positions remain explicit because they require different neighbors. This is algorithm structure, rather than replication for a particular number of SIMD lanes. The architecture wrappers contain the loads, vector operation mappings and narrow/interleaved stores.

## Compiler policy and diagnostics

Both sides of every compiler comparison used CFLAGS/CPPFLAGS emitted by FFmpeg configure for that compiler. GCC 12 native and cross builds retain `-O3 -fno-tree-vectorize`. GCC 16 and Clang 14/23 retain their configure-selected defaults. No global `-mavx2`, `-funroll-loops`, vectorization override, or fast-math flag was added. The AVX2 function retains its existing `target("avx2")` attribute and runtime CPU gate.

The initial shared-loop candidate could spill vector arrays. Scoped unroll hints expand only the two loops of trip count two. GCC `*-loop.opt` and Clang `*-remarks.yaml` explicitly report both loops completely unrolled; original `*.vec.miss` reports and exact build commands are retained. An empty missed-vectorization report under GCC 12 does not establish automatic vectorization: that pass is disabled. Here intrinsics supply SIMD independently.

Red/blue coefficient selection moves before the four pixel positions. SIMD narrowing and interleaving replace the C loop that extracts individual bytes. GDB traced the new and previous block functions from the same frame harness; disassembly shows no helper calls in the final hot kernel. The earlier loop-only variants can contain a cold stack-check failure call.

The final integrated wrapper produces byte-for-byte identical `.text` to the benchmarked candidate for GCC 12/16, Clang 14/23 and AArch64 GCC 12 (`*-exact.json`). This excludes debug metadata; source and symbol names differ.

## Native x86 frame-kernel benchmark

Intel Core i7-12800H, CPU affinity 2, thread CPU time, five randomized trials, all four Bayer8 patterns. Three warmups; 25/10/4 timed frames at 640x480/1080p/4K. Same compiled border implementation, frame traversal and original-cascade control. This measures the frame conversion harness, not a whole FFmpeg application. Ranges below are per-pattern medians across trials.

The machine was on battery with the powersave governor. Frequency was variable (an observed sample was about 895 MHz). Treat these as same-session comparisons, not universal timing claims. Some diagnostic compilations ran during the later public-API sweep. Repeat on stable power before publishing a headline speedup.

| Compiler | Size | Previous fused ms | Shared candidate ms | Time reduction |
|---|---|---:|---:|---:|
| gcc12 | 640x480 | 1.179–1.215 | 0.730–0.789 | 35.1–38.1% |
| gcc12 | 1920x1080 | 7.620–8.369 | 4.882–5.307 | 35.9–37.7% |
| gcc12 | 3840x2160 | 31.495–37.723 | 19.723–20.826 | 33.9–47.7% |
| gcc16 | 640x480 | 1.104–1.195 | 0.790–0.871 | 24.4–28.9% |
| gcc16 | 1920x1080 | 7.167–7.815 | 5.092–5.586 | 27.7–29.0% |
| gcc16 | 3840x2160 | 29.711–31.765 | 20.957–21.604 | 28.7–33.9% |
| clang14 | 640x480 | 0.872–0.919 | 0.648–0.680 | 25.7–29.2% |
| clang14 | 1920x1080 | 5.794–6.546 | 4.371–5.369 | 18.0–28.7% |
| clang14 | 3840x2160 | 22.422–23.973 | 16.852–18.000 | 19.7–28.6% |
| clang23 | 640x480 | 0.976–1.101 | 0.684–0.711 | 28.0–37.7% |
| clang23 | 1920x1080 | 6.878–7.270 | 4.537–4.791 | 30.3–37.3% |
| clang23 | 3840x2160 | 27.754–29.915 | 17.681–19.271 | 31.8–39.5% |

## Integrated public API benchmark

Existing static binary from the previous fused PR versus freshly rebuilt refactor, both GCC 12 with the same FFmpeg flags and external assembly enabled. Wall time, CPU 2, five alternating old/new trials, three warmups and 20 timed frames. Both binaries first passed output comparison. Context setup is excluded.

| API | Size | Previous fused ms | Shared candidate ms | Time reduction |
|---|---|---:|---:|---:|
| Legacy sws_scale | 640x480 | 1.176–1.266 | 0.772–0.875 | 27.2–38.8% |
| Legacy sws_scale | 1920x1080 | 7.891–8.490 | 5.076–5.299 | 34.3–39.9% |
| Legacy-initialized sws_scale_frame | 640x480 | 1.186–1.229 | 0.774–0.780 | 34.4–36.5% |
| Legacy-initialized sws_scale_frame | 1920x1080 | 7.938–8.794 | 5.102–5.188 | 35.7–42.0% |
| Dynamic frame graph (unchanged cascade) | 640x480 | 1.603–1.683 | 1.587–1.693 | -1.2–3.4% |
| Dynamic frame graph (unchanged cascade) | 1920x1080 | 11.576–12.003 | 11.550–12.815 | -7.5–0.2% |

The dynamic frame graph does not select this fused path. Its mixed results are a control showing no consistent gain; the observed variation includes an approximately 7.5% slower median in one 1080p case. No graph-path performance improvement is claimed.

## Memory and code size

The refactor adds no heap allocation. Both previous and new fused implementations avoid the same RGB24 frame. The memory probe measured the following temporary-image payloads, not total process RSS, allocator overhead or all scaler buffers:

| Size | Existing cascade | Previous/new fused |
|---|---:|---:|
| 640x480 | 921,600 bytes | 0 |
| 1920x1080 | 6,220,800 bytes | 0 |
| 3840x2160 | 24,883,200 bytes | 0 |

Thus RAM savings versus the cascade remain meaningful for affected workloads, but this cleanup does not save another RGB frame versus the previous fused implementation. Actual DRAM traffic was not measured.

| Compiler / target | Previous kernel `size` text bytes | Candidate |
|---|---:|---:|
| gcc12 | 1712 | 1134 |
| gcc16 | 1923 | 1154 |
| clang14 | 1386 | 1175 |
| clang23 | 1797 | 1414 |
| arm-gcc12 | 1280 | 912 |
| CFarm30 native AArch64 GCC 15.3 | 1276 | 872 |

`size` text includes read-only constants; these are kernel objects, not complete executable sizes. Compiler-reported `-fstack-usage` changed from 8→40 bytes (GCC 12), 104→40 (GCC 16), 104→24 (Clang 14), 88→0 (Clang 23), and 0→0 (AArch64 GCC 12). These reports are compiler/ABI estimates; x86 red-zone spill accesses are visible in disassembly. No universal stack-footprint reduction is claimed.

## Source readability and line counts

| Production implementation | Physical lines | Nonblank, noncomment lines |
|---|---:|---:|
| Previous scalar + AVX2 + NEON files | 385 | 305 |
| Candidate including shared template and both wrappers | 394 | 276 |

Physical lines increase slightly due to the added license/comments and compiler-hint compatibility handling. The reduction in code lines is modest. The larger maintenance benefit is one SIMD interpolation/rounding implementation instead of separate AVX2 and NEON copies. The scalar reference/border implementation remains separate.

This matches FFmpeg patterns: `libswscale/bayer_template.c` shares Bayer logic through template instantiations; `libswscale/x86/input.asm` parameterizes related RGB-to-luma kernels; AArch64 rgb2rgb separates SIMD blocks from scalar edges. No OpenCV comparison is needed to justify the structure. The short RGB24-to-Y scalar loop is a less complex algorithm and is not an appropriate line-count target for demosaicing plus range conversion.

## Correctness and regression checks

All listed runs passed:

- Native x86 GCC 12, AArch64 GCC 12 under QEMU cortex-a72, and big-endian PPC64 under QEMU power9: five FATE targets, sw_scale checkasm, and 8 independent concurrent contexts × 100 changing frames.
- FATE targets: sws-bayer-gray, sws-range-convert, sws-unscaled-threaded, sws-pixdesc-query, sws-floatimg-cmp. The Bayer test covers 13,568 cases / 40,704 frames per target, including forced scalar dispatch, all patterns, seven pixel patterns, stride signs, slice fallback, colorspace changes and threaded fallback.
- sw_scale checkasm: 1,728 tests native, 1,608 AArch64, 188 PPC64; 1,728 under native sanitizers.
- Each target: 343,327,680 bytes / 576 frames identical to both its saved previous-fused output and independently built unchanged-master output. Tested 3 APIs, 4 patterns, 4 sizes, 4 flag combinations and 3 frames. All streams SHA-256: `05121b0c7033839d33ec19f1ad02f186a0e83869b92b7336ba9ea63f78c18c49`.
- Native x86 and AArch64: 2,016 protected-row public API conversions each, both row edges and all stride signs; no RGB frame allocation in the selected fast path.
- Full rebuilt native Clang ASan/UBSan with leak detection: same FATE/checkasm targets, concurrent-context test and 2,016 protected-row cases. No sanitizer or leak report.
- Standalone candidate: 960 cases / 2,880 frames and 1,536 protected-row cases for each x86 compiler and AArch64 GCC 12; previous fused kernel and cascade both checked. Multiple intermediate candidates also passed.

These checks do not prove every possible input. Eligibility is unchanged: even, unscaled Bayer8→GRAY8, default bilinear/color settings, eligible full-frame legacy paths, supported AVX2/NEON CPU. No new odd-size, resize, custom-filter, gamma, AVX-512 or GPU behavior is introduced. PPC64 exercises fallback, not a new PPC SIMD kernel.

## Native ARM validation — CFarm30

Both complete implementations were built natively with Ubuntu GCC 15.3.0 and identical default FFmpeg configure options, using two build jobs. Its actual CFLAGS include `-O3 -fno-math-errno -fno-signed-zeros`, with automatic vectorization permitted by FFmpeg. No architecture flags or global optimization overrides were added.

The system reports Cortex-A520 and Cortex-A720 cores. CPU 2 has kernel CPU capacity 279 and maximum 1.8 GHz; CPU 0 has capacity 1024 and maximum 2.6 GHz. Seven alternating old/new trials, three warmups, 30 timed frames, wall time; timings pinned separately to each core. Full FATE and byte comparisons ran with normal OS scheduling.

| Core | API | Size | Previous fused ms | Candidate ms | Time reduction |
|---|---|---|---:|---:|---:|
| 2 | Legacy sws_scale | 640x480 | 2.318–2.422 | 1.912–1.950 | 17.5–20.2% |
| 2 | Legacy sws_scale | 1920x1080 | 15.110–15.918 | 12.271–12.824 | 18.4–21.7% |
| 2 | Legacy-initialized sws_scale_frame | 640x480 | 2.316–2.431 | 1.916–1.959 | 17.3–20.2% |
| 2 | Legacy-initialized sws_scale_frame | 1920x1080 | 15.142–15.933 | 12.257–12.489 | 18.9–21.6% |
| 2 | Dynamic frame graph (unchanged cascade) | 640x480 | 3.966–4.012 | 4.006–4.052 | -1.3–-0.6% |
| 2 | Dynamic frame graph (unchanged cascade) | 1920x1080 | 24.996–25.651 | 25.288–25.699 | -1.2–-0.2% |
| 0 | Legacy sws_scale | 640x480 | 0.678–0.692 | 0.553–0.562 | 17.2–20.1% |
| 0 | Legacy sws_scale | 1920x1080 | 4.480–4.575 | 3.632–3.694 | 17.6–20.6% |
| 0 | Legacy-initialized sws_scale_frame | 640x480 | 0.678–0.692 | 0.553–0.563 | 17.2–20.0% |
| 0 | Legacy-initialized sws_scale_frame | 1920x1080 | 4.481–4.578 | 3.634–3.694 | 17.6–20.6% |
| 0 | Dynamic frame graph (unchanged cascade) | 640x480 | 0.730–0.739 | 0.730–0.738 | -0.2–0.1% |
| 0 | Dynamic frame graph (unchanged cascade) | 1920x1080 | 4.752–4.808 | 4.747–4.806 | -0.1–0.1% |

Both native builds passed the same five FATE targets and all 1,608 sw_scale checkasm tests. The candidate and previous fused implementation produced 343,327,680 identical bytes / 576 frames, with the same SHA-256 as the local/QEMU comparison streams. The unchanged dynamic graph is essentially level on CPU 0; its roughly 0.2–1.3% differences on CPU 2 show the size of residual run variation. No graph speedup is claimed.

Archive SHA-256: `353802e585efbfc9a8bc968f10b3b3b7378e06879e2d1be87424dd8786c72a80`. The archive was downloaded, validated and extracted locally. Only source/build trees created for this run were removed from CFarm; result logs/archive were retained.

`native-validation.tar.gz` contains the complete previous-fused source archive, candidate patch and runner used on CFarm. Run `BAYER_JOBS=2 bash run.sh`. Its default benchmark chooses CPU 2 when available; `BAYER_CPU` selects another allowed core. No Git fetch is required.

## Artifacts

- `refactor.patch`: complete local change, including the new template; reverse-apply check passed.
- `final-bench-results.json`: raw frame-kernel timings; `bench.json`: public API medians and raw trials.
- `*-build.json`, configure logs and config.mak: exact compiler commands and flags.
- `*.vec.miss`, `*-loop.opt`, `*-remarks.yaml`, `*.asm`, `gdb-trace.log`: compiler/debugger evidence.
- `integrated-*-*.log`: platform FATE, checkasm, threads, guards and comparison evidence.

- `cfarm30-native-results.tar.gz` and `native-cfarm30/`: native build flags, FATE/checkasm, output comparison, CPU metadata, raw timings and medians on both core types.

## Candidate source hashes

```json
{
  "libswscale/bayer/grayscale.c": "6f9e90bb8bf3aacaab86f881569ff80d8430734118b0ead52c0ea7733c5e12f2",
  "libswscale/bayer/grayscale_template.h": "70c065ed679c1bdd50547c3a72714085008621c41601998fa56c977f840270d5",
  "libswscale/x86/bayer_gray.c": "9cf13d4ca509b201a18e924f24d4a96854285464637018a4a906ec2d80e3e4a1",
  "libswscale/aarch64/bayer_gray.c": "cbffdfb4ce3f88ec998eb04ee803c1efe43ebb5a3a6e73b14b020acc979a9135"
}
```
