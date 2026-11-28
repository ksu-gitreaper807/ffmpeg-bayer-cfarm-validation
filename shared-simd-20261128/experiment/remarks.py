from pathlib import Path
import json, subprocess, sys
p=Path(__file__).resolve().parent
cc=sys.argv[1]
cmd=json.loads((p/f'{cc}-build.json').read_text())[0]['command']
cmd=[x for x in cmd if not x.startswith(('-fopt-info', '-Rpass'))]
cmd=[str(p/f'{cc}-remarks.o') if x==str(p/f'{cc}-weights.o') else x for x in cmd]
if 'clang' in cc:
    cmd[1:1]=['-fsave-optimization-record', '-foptimization-record-file='+str(p/f'{cc}-remarks.yaml')]
else:
    cmd[1:1]=['-fopt-info-loop-optimized='+str(p/f'{cc}-loop.opt')]
r=subprocess.run(cmd,capture_output=True,text=True)
(p/f'{cc}-remarks-build.log').write_text(r.stdout+r.stderr)
if r.returncode: raise RuntimeError(r.stderr)
print(cc,'optimization remarks saved')
