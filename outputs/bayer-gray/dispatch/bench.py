import os,random,re,statistics,subprocess,sys
rng=random.Random(421)
try:
 cpus=os.sched_getaffinity(0);cpu=min(cpus);os.sched_setaffinity(0,{cpu});print('pinned_cpu',cpu,flush=True)
except (AttributeError,OSError,ValueError) as e:print('affinity_unavailable',e,flush=True)
base='outputs/bayer-gray/dispatch/profile'
variants={'reference':(base,'1'),'auto':(base,'0')}
if os.getenv('BAYER_AVX512_ENABLED')=='1':
 variants['avx512']=('outputs/bayer-gray/dispatch/profile-avx512','0')
for w,h,n in [(640,480,35),(1920,1080,8)]:
 for fmt in range(4):
  samples={key:[] for key in variants};hashes=set();order=list(variants)*5;rng.shuffle(order);routes={}
  for key in order:
   exe,ref=variants[key];p=subprocess.run([exe,str(fmt),str(w),str(h),str(n),ref],capture_output=True,text=True,timeout=300)
   if p.returncode:raise RuntimeError((key,p.stderr))
   d=dict(re.findall(r'(\w+)=([^ ]+)',p.stdout.strip()));hashes.add(d['hash']);samples[key].append(float(d['cpu_ms']));routes[key]=d['route']
   if key=='avx512' and (d['route']!='avx512' or int(d['vectors'])==0):raise RuntimeError(('AVX-512 selected but did not execute',d))
   print('RUN',fmt,w,h,key,d['route'],d['cpu_ms'],flush=True)
  if len(hashes)!=1:raise RuntimeError(('output hash mismatch',hashes))
  for key in variants:
   v=samples[key];print('SUMMARY fmt=%d size=%dx%d variant=%s route=%s median_ms=%.6f min_ms=%.6f max_ms=%.6f'%(fmt,w,h,key,routes[key],statistics.median(v),min(v),max(v)),flush=True)
