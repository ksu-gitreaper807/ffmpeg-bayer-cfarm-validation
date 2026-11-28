import json, os, shlex, subprocess, sys
from pathlib import Path

p = Path(__file__).resolve().parent
root = p.parents[2]
src = root / 'work/bayer-gray-prototype'
container = str(root).startswith('/job')
compiler = sys.argv[1]
arm = 'aarch64' in compiler
label = sys.argv[2]
build = root / ('work/bayer-integrated-aarch64' if arm else 'work/bayer-integrated-build')

def run(cmd, log):
    result = subprocess.run(list(map(str, cmd)), capture_output=True, text=True)
    (p / log).write_text(result.stdout + result.stderr)
    if result.returncode:
        raise RuntimeError(f'{cmd}: {result.stderr[-2500:]}')
    return result.stdout

if compiler in ['gcc', 'aarch64-linux-gnu-gcc'] and container:
    flags_file = build / 'ffbuild/config.mak'
else:
    config = p / ('config-' + label)
    config.mkdir(exist_ok=True)
    cmd = [src / 'configure', '--cc=' + compiler, '--disable-everything', '--disable-programs',
           '--disable-doc', '--disable-network', '--disable-autodetect', '--disable-x86asm',
           '--enable-swscale', '--enable-avutil', '--disable-avcodec', '--disable-avformat',
           '--disable-avfilter', '--disable-avdevice', '--disable-swresample', '--enable-debug=3']
    if not (config / 'ffbuild/config.mak').exists():
        result = subprocess.run(list(map(str, cmd)), cwd=config, capture_output=True, text=True)
        (p / f'{label}-configure.log').write_text(result.stdout + result.stderr)
        if result.returncode: raise RuntimeError(result.stderr)
    flags_file = config / 'ffbuild/config.mak'

config = dict(line.split('=', 1) for line in flags_file.read_text().splitlines() if '=' in line)
flags = shlex.split(config['CFLAGS'])
cpp = shlex.split(config['CPPFLAGS'].replace('$(SRC_PATH)', str(src)))
inc = ['-I' + str(build), '-I' + str(src)]
libs = [build / 'libswscale/libswscale.a', build / 'libavutil/libavutil.a', '-lm', '-pthread']
arch = 'arm' if arm else 'x86'
harness = p / ('harness-arm.c' if arm else 'harness.c')
guard = p / ('guard-arm.c' if arm else 'guard.c')
run([compiler, *flags, *cpp, *inc, '-c', harness, '-o', p / f'{label}-harness.o'], f'{label}-harness-build.log')
run([compiler, *flags, *cpp, *inc, '-c', guard, '-o', p / f'{label}-guard.o'], f'{label}-guard-build.log')
run([compiler, *flags, *cpp, *inc, '-c', p / f'original-{arch}.c', '-o', p / f'{label}-original.o'], f'{label}-original-build.log')
records = []
for store in (sys.argv[3:] or ['scalar', 'packed']):
    name = f'{label}-{store}'
    diagnostics = ['-Rpass=loop-unroll', '-Rpass-missed=loop-vectorize', '-Rpass=slp-vectorizer'] if 'clang' in compiler else ['-fopt-info-vec-missed=' + str(p / f'{name}.vec.miss')]
    cmd = [compiler, *flags, *cpp, *inc, *diagnostics,
           *(['-DSCALAR_STORE'] if store == 'scalar' else []),
           *(['-DBAYER_UNROLL'] if store in ['unroll', 'weights'] else []),
           '-c', p / f'{arch}.c', '-o', p / f'{name}.o']
    run(cmd, f'{name}-build.log')
    run([compiler, p / f'{label}-harness.o', p / f'{label}-original.o', p / f'{name}.o', *libs, '-o', p / name], f'{name}-link.log')
    run([compiler, p / f'{label}-guard.o', p / f'{label}-original.o', p / f'{name}.o', *libs, '-o', p / f'{name}-guard'], f'{name}-guard-link.log')
    emu = ['qemu-aarch64', '-cpu', 'cortex-a72', '-L', '/usr/aarch64-linux-gnu'] if arm else []
    run([*emu, p / name], f'{name}-correctness.log')
    run([*emu, p / f'{name}-guard'], f'{name}-guard.log')
    dis = 'aarch64-linux-gnu-objdump' if arm else 'objdump'
    asm = run([dis, '-d', p / f'{name}.o'], f'{name}.asm')
    size = run(['size', p / f'{name}.o', p / f'{label}-original.o'], f'{name}-size.log')
    records.append(dict(name=name, command=list(map(str, cmd)), flags_file=str(flags_file), size=size))
    print(name, 'correctness and guarded rows PASS', flush=True)
(p / f'{label}-build.json').write_text(json.dumps(records, indent=2))
