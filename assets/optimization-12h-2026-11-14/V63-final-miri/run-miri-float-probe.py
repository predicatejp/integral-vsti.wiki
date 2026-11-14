import json,os,pathlib,subprocess,sys,time
r=pathlib.Path(sys.argv[1]);result=[]
for mode,flags in [('default',''),('no-extra-rounding-error','-Zmiri-no-extra-rounding-error')]:
 cmd=['cargo','+nightly-2026-10-18','miri','test','--manifest-path',str(r/'miri-float-probe/Cargo.toml'),'--','--nocapture','--test-threads=1']
 start=time.monotonic(); p=subprocess.run(cmd,env=dict(os.environ,MIRIFLAGS=flags),capture_output=True,text=True)
 log=p.stdout+p.stderr;(r/'results'/f'miri-float-probe-{mode}.txt').write_text(log)
 result.append(dict(mode=mode,flags=flags,command=cmd,returncode=p.returncode,elapsed_seconds=time.monotonic()-start,output=log))
 if p.returncode:break
(r/'results/miri-float-probe.json').write_text(json.dumps(result,indent=2)+'\n')
for x in result:print(x['mode'],x['returncode'],x['elapsed_seconds'],x['output'])
assert all(x['returncode']==0 for x in result)
