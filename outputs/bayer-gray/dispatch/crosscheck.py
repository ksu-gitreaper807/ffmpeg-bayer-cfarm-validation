import hashlib,itertools,json,subprocess,sys
expected=json.load(open('outputs/bayer-gray/dispatch/expected.json'));n=0
for fmt,(w,h),mode in itertools.product(range(4),[(4,4),(36,18),(130,98),(640,480)],[0,1]):
 p=subprocess.run(['outputs/bayer-gray/dispatch/dump',str(fmt),str(w),str(h),str(mode)],capture_output=True)
 key=f'{fmt}-{w}-{h}-{mode}'
 if p.returncode or hashlib.sha256(p.stdout).hexdigest()!=expected[key]:print('FAIL',key,p.returncode,p.stderr.decode(errors='replace'));sys.exit(1)
 n+=1
print('PASS',n,'native outputs match SHA-256 of same deterministic x86 reference/dispatch output')
