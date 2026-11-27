import os,subprocess,statistics,json,pathlib,re
out=pathlib.Path(os.environ.get("BAYER_RESULTS", pathlib.Path(__file__).parent))
allowed=sorted(os.sched_getaffinity(0))
core=int(os.environ.get("BAYER_CPU", allowed[min(2,len(allowed)-1)]))
if core not in allowed: raise SystemExit("BAYER_CPU is outside the allowed CPU set")
records={}
for rep in range(int(os.environ.get("BAYER_REPEATS", "5"))):
 for side in (['base','build'] if rep%2==0 else ['build','base']):
  r=subprocess.run([str(out/f'api-{side}'),os.environ.get('BAYER_ITERATIONS', '30')],capture_output=True,text=True,check=True,preexec_fn=lambda: os.sched_setaffinity(0,{core}))
  (out/f'bench-{rep}-{side}.log').write_text(r.stdout)
  for line in r.stdout.splitlines():
   m=re.fullmatch(r'api=(\d+) fmt=(\d+) size=(\d+x\d+) ms=([\d.]+)',line)
   if m:
    key=tuple(m.groups()[:3]);records.setdefault(key,{}).setdefault(side,[]).append(float(m[4]))
rows=[]
for (api,fmt,size),vals in records.items():
 a=statistics.median(vals['base']);b=statistics.median(vals['build'])
 rows.append(dict(api=api,pattern=fmt,size=size,baseline_ms=a,patched_ms=b,time_reduction_pct=100*(1-b/a),speedup=a/b,raw=vals))
(out/'bench.json').write_text(json.dumps(dict(affinity_core=core,iterations=int(os.environ.get("BAYER_ITERATIONS", "30")),repeats=int(os.environ.get("BAYER_REPEATS", "5")),rows=rows),indent=2))
for row in rows:
 if row['api']=='0': print({k:v for k,v in row.items() if k!='raw'},flush=True)
