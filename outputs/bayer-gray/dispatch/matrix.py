import itertools,os,subprocess,sys,re
arch=sys.argv[1] if len(sys.argv)>1 else 'native'
q={'native':[],'aarch64':['qemu-aarch64','-cpu','cortex-a72','-L','/usr/aarch64-linux-gnu'],'ppc64be':['qemu-ppc64','-cpu','power8','-L','/usr/powerpc64-linux-gnu']}[arch]
exe=os.getenv('BAYER_DISPATCH_BIN','outputs/bayer-gray/dispatch/dispatch'+('' if arch=='native' else '-'+arch));n=0;routes={}
for fmt,(w,h),flip,cpu,seed in itertools.product(range(4),[(4,4),(10,6),(12,6),(18,8),(20,8),(34,18),(36,18),(66,64),(130,98)],['normal','flip'],['auto','off'],[0,91]):
 env=os.environ.copy()
 if cpu=='off':env['DISPATCH_FORCE_NO_SIMD']='1'
 cmd=q+[exe,str(fmt),str(w),str(h),'1',str(seed),'auto',flip]
 p=subprocess.run(cmd,capture_output=True,text=True,env=env,timeout=60)
 if p.returncode:print('FAIL',arch,cmd,cpu,p.returncode,p.stderr,flush=True);sys.exit(1)
 m=re.search(r'route=(\w+) vectors=(\d+)',p.stdout);route=m.group(1);v=int(m.group(2));routes[route]=routes.get(route,0)+1
 if cpu=='off' and route!='reference':print('FAIL disabled CPU flags',p.stdout);sys.exit(1)
 if route!='reference' and not v:print('FAIL SIMD selected but not executed',p.stdout);sys.exit(1)
 n+=1
print('PASS',arch,n,'cases',n*5,'frames routes',routes,flush=True)
