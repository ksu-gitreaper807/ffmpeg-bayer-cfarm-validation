import json, subprocess, sys, hashlib
from pathlib import Path
p = Path(__file__).resolve().parent
root = p.parents[2]
cc = sys.argv[1]
arm = cc.startswith('arm-')
record = json.loads((p / f'{cc}-build.json').read_text())[0]
cmd = record['command']
cmd = [x for x in cmd if x != '-DBAYER_UNROLL']
obj = p / f'{cc}-integrated.o'
src = root / ('work/bayer-gray-prototype/libswscale/aarch64/bayer_gray.c' if arm else 'work/bayer-gray-prototype/libswscale/x86/bayer_gray.c')
name = 'ff_sws_bayer_gray_block_neon' if arm else 'ff_sws_bayer_gray_block_avx2'
cmd = [str(src) if x == str(p / ('arm.c' if arm else 'x86.c')) else
       str(obj) if x == str(p / f'{cc}-weights.o') else x for x in cmd]
cmd.insert(1, f'-D{name}=candidate_block')
result = subprocess.run(cmd, capture_output=True, text=True)
(p / f'{cc}-integrated-build.log').write_text(result.stdout + result.stderr)
if result.returncode: raise RuntimeError(result.stderr)
sections = {}
for version in ['weights', 'integrated']:
    out = p / f'{cc}-{version}.text'
    subprocess.run(['aarch64-linux-gnu-objcopy' if arm else 'objcopy', '-O', 'binary', '--only-section=.text', p / f'{cc}-{version}.o', out], check=True)
    sections[version] = out.read_bytes()
match = sections['weights'] == sections['integrated']
(p / f'{cc}-exact.json').write_text(json.dumps(dict(command=cmd, text_matches_benchmarked_kernel=match,
                                                 hashes={k:hashlib.sha256(v).hexdigest() for k,v in sections.items()}),indent=2))
print(cc, 'exact integrated .text matches benchmarked candidate:', match)
if not match: raise SystemExit(1)
