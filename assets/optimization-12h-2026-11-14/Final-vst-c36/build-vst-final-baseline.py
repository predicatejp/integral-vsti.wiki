from pathlib import Path
import hashlib,json,os,shutil,subprocess
r=Path('<experiment>');tree=r/'baseline';target=r/'automation/target';out=r/'vst-final-artifacts'
assert subprocess.check_output(['git','rev-parse','HEAD'],cwd=tree,text=True).strip()=='d937f28ad00e755a1aefd7c0c01dd967464a630a'
base_env=dict(os.environ,CARGO_HOME='/tmp/sample-vsti-ci-cargo',CARGO_TARGET_DIR=str(target),CARGO_BUILD_JOBS='8',CARGO_INCREMENTAL='0')
for platform in ['linux','windows']:
 dest=out/platform;dest.mkdir(parents=True,exist_ok=True)
 env=base_env.copy();args=['cargo','build','--release','--locked']
 if platform=='linux':
  env['LIBRARY_PATH']='/tmp/sample-vsti-x11/root/usr/lib/x86_64-linux-gnu';source=target/'release/libintegral.so';extension='.so';probe='probe'
 else:
  flags=['-C','target-feature=+crt-static','-C','linker=<llvm-root>/usr/lib/llvm-19/bin/lld-link','-C','linker-flavor=lld-link','-C','link-arg=-nodefaultlib:ucrt','-C','link-arg=-defaultlib:libucrt','-C','link-arg=/ignore:4099']
  for suffix in ['crt/lib/x86_64','sdk/lib/um/x86_64','sdk/lib/ucrt/x86_64']:flags+=['-Lnative=<windows-sdk-root>/'+suffix]
  env.update(RUSTFLAGS=' '.join(flags),LD_LIBRARY_PATH='<llvm-root>/usr/lib/x86_64-linux-gnu')
  args+=['--target=x86_64-pc-windows-msvc'];source=target/'x86_64-pc-windows-msvc/release/integral.dll';extension='.dll';probe='probe.exe'
 (tree/'src/lib.rs').touch();subprocess.run(args,cwd=tree,env=env,check=True)
 shutil.copy2(source,dest/('before'+extension));shutil.copy2(r/'vst-pitch-artifacts'/probe,dest/probe)
 meta=dict(before=dict(tree=str(tree),commit='d937f28ad00e755a1aefd7c0c01dd967464a630a',binary_sha256=hashlib.sha256((dest/('before'+extension)).read_bytes()).hexdigest()))
 (dest/'implementations.json').write_text(json.dumps(meta,indent=2)+'\n')
 if platform=='linux':
  subprocess.run([str(r/'vst-pitch-artifacts/order-check'),str(dest/('before'+extension)),'--check'],check=True)
