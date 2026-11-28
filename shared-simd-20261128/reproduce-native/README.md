# Native reproduction

Requires a C compiler, make, Git and Python 3 (plus NASM on x86). Builds use FFmpeg default configure-selected flags with two jobs. Both sides are built from the same source archive; the candidate applies the included patch.

```sh
git clone --single-branch --branch wip/bayer-gray-fused-prototype https://code.ffmpeg.org/ksu-gitreaper807/FFmpeg.git FFmpeg
git -C FFmpeg archive --format=tar.gz --output="$PWD/ffmpeg-source.tar.gz" 5ee40d5e3c56823cd968550a8fb871df11f01e38
BAYER_JOBS=2 bash run.sh
```

Set `BAYER_CPU=0` (or another allowed core) to choose affinity. The default selects the third allowed CPU when available. Set `BAYER_REPEATS` / `BAYER_ITERATIONS` to change the defaults of 7 trials / 30 frames. The result archive contains FATE/checkasm logs, compiler/configuration details, output hashes and raw timings. The runner compares previous-fused output with the shared-SIMD candidate; it does not compare with unchanged upstream.

The experiment directory is a record of the local compiler investigation, with its original build-layout assumptions. Use this native runner for standalone reproduction.
