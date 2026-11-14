import datetime,json,os,pathlib,subprocess,sys,time
root=pathlib.Path(sys.argv[1]);test=sys.argv[2]
name=test.rsplit('::',1)[-1]+(sys.argv[3] if len(sys.argv)>3 else '');toolchain='nightly-2026-10-18'
manifest=root/'miri-c32-voice/Cargo.toml'; out=root/'results'/('miri-c32-'+name)
cmd=['cargo','+'+toolchain,'miri','test','--manifest-path',str(manifest),test,'--','--exact','--test-threads=1']
source=root/'snapshots/c32-adaa-cells';sha=subprocess.check_output(['git','-C',str(source),'rev-parse','HEAD'],text=True).strip()
version=subprocess.check_output(['rustc','+'+toolchain,'-Vv'],text=True).strip()
start=time.monotonic();utc=datetime.datetime.now(datetime.timezone.utc).isoformat()
with out.with_suffix('.txt').open('w')as f:r=subprocess.run(cmd,stdout=f,stderr=subprocess.STDOUT)
result=dict(test=test,miriflags=os.environ.get('MIRIFLAGS',''),source_commit=sha,toolchain=version,command=cmd,cpu_affinity=sorted(os.sched_getaffinity(0)),started_utc=utc,finished_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),elapsed_seconds=time.monotonic()-start,returncode=r.returncode)
out.with_suffix('.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps(result));print(out.with_suffix('.txt').read_text()[-4000:]);raise SystemExit(r.returncode)
