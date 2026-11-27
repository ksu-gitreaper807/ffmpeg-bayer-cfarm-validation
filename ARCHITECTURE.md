# Integrated Bayer-to-grayscale: architecture and constraints

These tables describe the implementation measured at FFmpeg commit `ced10288142e42e2a8136644bf3995dfda8f6b6c`, not a proposed implementation for every architecture.

## Architecture and implementation

| Target | Without the new intrinsic kernel | New SIMD intrinsic implementation | Runtime selection | Integrated validation | Measured performance |
|---|---|---|---|---|---|
| x86-64, AVX2 | Existing FFmpeg cascade | AVX2, 256-bit registers | Selected for eligible conversions when FFmpeg detects AVX2 | Native API matrix, byte comparisons, FATE, checkasm, ASan/UBSan and protected rows passed | 45.4–61.2% less time at 1920x1080 in the recorded synthetic sws_scale run |
| x86-64, AVX-512 | Existing FFmpeg cascade, or AVX2 when available | AVX-512 source, 512-bit registers, compiled | AVX-512 is not selected; native execution and performance validation pending | Compilation only; QEMU max did not expose AVX-512 in this environment | Unmeasured |
| AArch64 / ARM64, NEON | Existing FFmpeg cascade | NEON, 128-bit registers | Selected for eligible conversions when FFmpeg detects NEON | QEMU API matrix, byte comparisons, FATE, checkasm and protected rows passed | Integrated native ARM measurement pending; prior phone timings were for the standalone prototype |
| PowerPC64, big endian | Existing FFmpeg converter | No new VSX/AltiVec fused kernel | Existing cascade | QEMU API matrix, byte comparisons, FATE and existing checkasm passed | No new-kernel speedup claimed |
| x86, 32 bit | Existing FFmpeg converter | AVX2 source is shared with x86-64, subject to compiler checks | Eligible when compiled and supported; local 32-bit validation pending | Not validated locally for this integration | Unmeasured |
| ARM, 32 bit | Existing FFmpeg converter | No new ARM32 kernel | Existing converter | Not validated locally for this integration | Unmeasured |
| RISC-V, LoongArch, other FFmpeg targets | Existing FFmpeg converter | No new fused implementation | Existing converter | Not validated locally for this integration | Unmeasured |

The portable fused C routine handles borders and tails and serves as a checkasm reference. It is not selected as a full-frame fast path on CPUs without AVX2/NEON. “Without the new intrinsic kernel” does not guarantee scalar machine code: the established FFmpeg converter may use its own assembly, and compilers may auto-vectorize C.

The widest register set is not automatically the fastest. An AVX-512 dispatch policy needs native measurements as well as correctness validation.

## Conversion eligibility

| Constraint | Fused path | Other cases / tradeoff |
|---|---|---|
| Input format | RGGB8, BGGR8, GBRG8, GRBG8 | Other formats use the existing converter |
| Output format | GRAY8 | Other output formats use the existing converter |
| Dimensions | Even width and height, unchanged resolution | Odd sizes and resizing use the existing converter |
| Minimum dimensions | AVX2: 20x6; NEON: 12x6 | Smaller images use the existing converter |
| Algorithm flags | Exactly SWS_BILINEAR | Other flags, including bitexact/accurate rounding, fall back conservatively |
| Color processing | Default matrices, brightness, contrast, saturation; gamma disabled; normalized default ranges | Custom settings use the existing pipeline |
| Filters | No custom source/destination filters | Existing filtering pipeline |
| Dithering | AUTO or NONE | Other modes use the existing pipeline |
| Input/output slices | Full input and output frames | A partial slice disables the fused path for that context |
| Strides and alignment | Positive/negative source and destination strides, unaligned row starts | Tested with sentinels and protected row boundaries |
| Later colorspace setter call | Conservatively disables fusion, even if values happen to match | The retained cascade provides fallback |
| Legacy sws_scale, full frame | Integrated and measured | Frame-sized RGB temporary is avoided when eligible |
| Legacy-initialized sws_scale_frame | Can reach the fused legacy path; output comparison and separate timing records included | Same eligibility conditions apply |
| Dynamic sws_scale_frame graph | Current graph splits cascaded contexts into separate passes | No fused-path performance benefit is claimed for this API; its output was compared with baseline |
| Threading | Eligible single-context, full-frame legacy calls use fusion | Sliced worker calls retain the established cascade; threaded correctness covered |
| Memory | Eligible 1920x1080 conversion avoids 6,220,800 RGB pixel bytes | Cascade contexts are retained and the RGB buffer is allocated if fallback is needed |

## Recorded native x86 sws_scale results

Default bilinear Bayer8 to GRAY8, 1920x1080, one thread, five alternating paired runs, 30 timed conversions per case, CPU affinity 2, GCC 12 with x86 assembly enabled in both builds. These are synthetic measurements on a busy host, with substantial variability.

| Bayer pattern | Unchanged median ms/frame | Integrated AVX2 median ms/frame | Less conversion time | Throughput ratio |
|---|---:|---:|---:|---:|
| RGGB | 7.050 | 3.851 | 45.4% | 1.83x |
| BGGR | 7.066 | 3.461 | 51.0% | 2.04x |
| GBRG | 7.981 | 3.098 | 61.2% | 2.58x |
| GRBG | 8.343 | 3.346 | 59.9% | 2.49x |

A reduction in conversion time is different from a throughput increase. For example, 50% less time corresponds to 2x throughput for the timed conversion. These figures do not measure total application throughput.

[Raw paired measurements](integrated/bench.json) · [Validation report](integrated/validation.md) · [Reproduce](README.md)
