# Native CFarm results: standalone Bayer grayscale prototype

These records test validation-repository revision
`933878eba741dbc183a8e323edf3a2e07e97a3fe` (`main`), using unmodified FFmpeg
`05c674c9132eb13e65e3fb6e9b4cf1cad1219fd5` as the dependency/reference.
They do not execute the integrated FFmpeg patch or its later strip/odd-size work.
The original archives are preserved alongside extracted text logs.

| Host | Platform | Selected routes | Result |
|---|---|---|---|
| cfarm151 | Cascade Lake x86-64 VM | AVX2, experimental AVX-512, reference | Both matrices passed: 288 cases / 1,440 frames each; both protected-row checks passed: 1,408 cases each |
| cfarm30 | Native AArch64, GCC 15.3 | NEON, reference | Matrix passed: 288 cases / 1,440 frames; protected rows passed: 1,408 cases |
| cfarm121 | Native big-endian POWER10, GCC 16.2 | Reference fallback | Matrix passed: 288 cases / 1,440 frames; protected rows passed: 1,408 cases |

All three runs also passed 60-frame previous-implementation comparisons,
eight independent contexts times 100 frames, and 32 deterministic x86-reference
hash comparisons. Their three upstream FATE targets passed against the unmodified
FFmpeg dependency; prototype correctness is checked by the separate diagnostics.
AVX-512 is outside the proposed AVX2/NEON-only integrated contribution.

## Timings

Synthetic 1920x1080 Bayer8-to-GRAY8 conversion, all four Bayer patterns:

| Host | Reference median ms/frame | Selected implementation median ms/frame | Interpretation |
|---|---:|---:|---|
| cfarm151 | 14.65–14.73 | AVX2: 2.91–3.08; AVX-512: 1.72–1.75 | NASM/YASM was absent, so reference-versus-prototype speedups are not representative of an assembly-enabled baseline. AVX-512 took about 40–43% less time than AVX2 in this experiment. |
| cfarm30 | 4.78–4.82 | NEON: 4.40–4.53 | About 5–9% less conversion time on the tested CPU/core |
| cfarm121 | 12.74–13.31 | Auto/reference: 12.78–13.17 | Both routes use the original converter; no optimization gain is established |

See each host's `benchmark.log`, `machine.txt`, and `configure.log` for raw
records and configuration. Shared-host timings are not application throughput
or universal architecture speedups. Integrated-patch measurements are recorded
separately under `integrated/`.
