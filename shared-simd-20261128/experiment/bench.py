import json, os, random, re, statistics, subprocess, sys
from pathlib import Path

p = Path(__file__).resolve().parent
labels = sys.argv[1:] or ['gcc12', 'gcc16', 'clang14', 'clang23']
cpu = sorted(os.sched_getaffinity(0))[2]
rng = random.Random(9172)
stores = os.environ.get('BAYER_STORES', 'scalar,packed,unroll,weights').split(',')
jobs = [(cc, store, w, h) for cc in labels for store in stores
        for w, h in [(640,480), (1920,1080), (3840,2160)]]
results = []
for trial in range(int(os.environ.get('BAYER_TRIALS', '5'))):
    rng.shuffle(jobs)
    for cc, store, w, h in jobs:
        exe = p / f'{cc}-{store}'
        loops = 25 if w == 640 else 10 if w == 1920 else 4
        result = subprocess.run([str(exe), str(loops), str(w), str(h)], capture_output=True,
                                text=True, check=True,
                                preexec_fn=lambda: os.sched_setaffinity(0, {cpu}))
        (p / f'{cc}-{store}-{w}-trial{trial}.log').write_text(result.stdout + result.stderr)
        for line in result.stdout.splitlines():
            m = re.fullmatch(r'fmt=(\d+) size=(\d+x\d+) mode=(\d+) ms=([\d.]+)', line)
            if m:
                results.append(dict(compiler=cc, store=store, width=w, height=h,
                                    trial=trial, pattern=int(m[1]), mode=int(m[3]), ms=float(m[4])))
    (p / os.environ.get('BAYER_BENCH_FILE', 'bench-results.json')).write_text(json.dumps(dict(cpu=cpu, samples=results), indent=2))
    print('Finished randomized benchmark trial', trial+1, flush=True)
print('DONE')
