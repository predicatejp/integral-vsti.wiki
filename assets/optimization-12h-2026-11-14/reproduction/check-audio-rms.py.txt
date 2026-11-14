"""Compare both channels against absolute full scale; preserve compact per-case metrics."""
from pathlib import Path
import argparse, hashlib, json, subprocess, tempfile
import numpy as np

p=argparse.ArgumentParser()
p.add_argument('reference',type=Path)
p.add_argument('candidate',type=Path)
p.add_argument('output',type=Path)
p.add_argument('--manifest',type=Path)
p.add_argument('--rates',nargs='+',type=int,default=[44100,48000,96000])
p.add_argument('--seconds',type=int,default=4)
p.add_argument('--cache-reference',type=Path)
args=p.parse_args()
metadata={side:json.loads(binary.with_name('metadata.json').read_text()) for side,binary in [('reference',args.reference),('candidate',args.candidate)]}
for field in ['suite_sha256','harness_sha256','random_initialization_sha256']:
    assert metadata['reference'][field]==metadata['candidate'][field], field
if args.cache_reference: args.cache_reference.mkdir(parents=True,exist_ok=True)
names=subprocess.check_output([str(args.reference),'--list'],text=True).splitlines()
manifest=json.loads(args.manifest.read_text()) if args.manifest else [dict(name=n,case=n,overrides=[]) for n in names]
assert len({m['name'] for m in manifest})==len(manifest)
def db(value): return float(20*np.log10(value)) if value>0 else None
results=[]
args.output.parent.mkdir(parents=True,exist_ok=True)
with tempfile.TemporaryDirectory(prefix='audio-pair-',dir=args.output.parent) as temp:
    for rate in args.rates:
        for case in manifest:
            block=case.get('block',256)
            seconds=case.get('seconds',args.seconds)
            data=[]
            for side,binary in [('reference',args.reference),('candidate',args.candidate)]:
                out=Path(temp)/(side+'.f64')
                cache=None
                if side=='reference' and args.cache_reference:
                    key=json.dumps([metadata[side]['binary_sha256'],rate,block,seconds,case],sort_keys=True).encode()
                    cache=args.cache_reference/(hashlib.sha256(key).hexdigest()+'.f64')
                if cache is None or not cache.is_file():
                    subprocess.run([str(binary),str(rate),str(block),str(seconds),case['case'],str(out),*case.get('overrides',[])],check=True,stdout=subprocess.DEVNULL)
                    if cache is not None: out.replace(cache)
                if cache is not None: out=cache
                samples=np.fromfile(out,dtype='<f8').reshape(-1,2)
                assert samples.shape==(rate*seconds,2) and np.isfinite(samples).all()
                data.append(samples)
            a,b=data;diff=b-a
            peak=float(np.max(np.abs(diff)))
            rms=float(np.sqrt(np.mean(diff*diff)))
            energy=float(np.sqrt(np.mean(a*a)))
            d32=b.astype(np.float32).astype(np.float64)-a.astype(np.float32).astype(np.float64)
            peak32=float(np.max(np.abs(d32)))
            rms32=float(np.sqrt(np.mean(d32*d32)))
            rms_channels=np.sqrt(np.mean(diff*diff,axis=0))
            rms32_channels=np.sqrt(np.mean(d32*d32,axis=0))
            row=dict(name=case['name'],case=case['case'],rate=rate,block=block,seconds=seconds,
                overrides=case.get('overrides',[]),max_abs=peak,rms=rms,peak_dbfs=db(peak),rms_dbfs=db(rms),
                relative_rms_db=db(rms/energy) if energy else None, reference_rms=energy,
                float32_max_abs=peak32,float32_rms=rms32,float32_peak_dbfs=db(peak32),
                passed=max(float(np.max(rms_channels)),float(np.max(rms32_channels)))<=1e-4 and (bool(np.any(a)) or not bool(np.any(b))),
                rms_channels=rms_channels.tolist(), float32_rms_channels=rms32_channels.tolist(), peak_gate_passed=max(peak,peak32)<=1e-4,
                reference_sha256=hashlib.sha256(a.tobytes()).hexdigest(),candidate_sha256=hashlib.sha256(b.tobytes()).hexdigest())
            results.append(row)
            if not row['passed']: print('FAIL',row,flush=True)
        print(rate,len(manifest),'cases; max error',max(r['max_abs'] for r in results if r['rate']==rate),flush=True)
args.output.write_text(json.dumps(dict(implementations=metadata,manifest=manifest,rms_limit=1e-4,comparison_metric="absolute per-channel RMS, full scale=1; peak reported separately",results=results),separators=(',',':'),allow_nan=False)+'\n')
raise SystemExit(0 if all(r['passed'] for r in results) else 1)
