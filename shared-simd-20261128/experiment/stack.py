import json, subprocess, sys
from pathlib import Path
p=Path(__file__).resolve().parent
cc=sys.argv[1]
record=json.loads((p/f'{cc}-build.json').read_text())[0]
for version in ['original','weights']:
    cmd=record['command'].copy()
    arch='arm' if cc.startswith('arm-') else 'x86'
    cmd=[str(p/f'original-{arch}.c') if version=='original' and x==str(p/f'{arch}.c') else
         str(p/f'{cc}-{version}-stack.o') if x==str(p/f'{cc}-weights.o') else x for x in cmd]
    cmd.insert(1,'-fstack-usage')
    r=subprocess.run(cmd,capture_output=True,text=True)
    (p/f'{cc}-{version}-stack-build.log').write_text(r.stdout+r.stderr)
    if r.returncode: raise RuntimeError(r.stderr)
    print(cc,version,(p/f'{cc}-{version}-stack.su').read_text().strip())
