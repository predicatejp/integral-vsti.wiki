#!/usr/bin/env python3
"""Campaign-only full-scale sample error comparison. No alignment or gain fitting."""
import argparse, hashlib, json, os, shutil, subprocess, tempfile
from pathlib import Path
import numpy as np
os.environ.setdefault('MPLCONFIGDIR',str(Path(__file__).resolve().parent/'mplconfig'))
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
ROOT=Path.cwd()
WORK=Path(__file__).resolve().parent
DUMP=r'''
fn main() {
    use std::io::Write;
    let args: Vec<_> = std::env::args().collect();
    let destination=std::path::Path::new(&args[1]);
    let rate:usize=args[2].parse().unwrap();
    let seconds:usize=args[3].parse().unwrap();
    let block:usize=args[4].parse().unwrap();
    for case in cases() {
        let sc=scenario(&case,rate,block,rate*seconds);
        let mut playback=Playback::new(&sc,rate);
        let mut output=vec![[0.0;2];rate*seconds];
        playback.generate_samples(&sc,block,&mut output);
        let mut file=std::io::BufWriter::new(std::fs::File::create(destination.join(format!("{}-{}.f64",case.name,rate))).unwrap());
        for sample in output.iter().flatten(){file.write_all(&sample.to_le_bytes()).unwrap();}
    }
}
'''
def main():
    p=argparse.ArgumentParser();p.add_argument('--before',type=Path,required=True);p.add_argument('--after',type=Path,required=True);p.add_argument('--output',type=Path,required=True);p.add_argument('--rates',type=int,nargs='+',default=[44100,48000,96000]);p.add_argument('--seconds',type=int,default=6);p.add_argument('--block',type=int,default=256);p.add_argument('--stress',action='store_true');p.add_argument('--harness',type=Path,default=ROOT/'benchmarks/standard.rs');p.add_argument('--main-source',type=Path);p.add_argument('--before-lib',type=Path);p.add_argument('--after-lib',type=Path);args=p.parse_args()
    args.output.mkdir(parents=True,exist_ok=True)
    source=args.harness.read_text().split('fn main() {')[0]+(args.main_source.read_text() if args.main_source else (Path(__file__).resolve().parent/'stress-main.rs').read_text() if args.stress else DUMP)
    meta={'rates':args.rates,'seconds':args.seconds,'block':args.block,'criterion':'maximum absolute stereo sample error < 0.001; no time alignment or amplitude fitting','harness_sha256':hashlib.sha256(source.encode()).hexdigest(),'cases':[]}
    with tempfile.TemporaryDirectory(prefix='audio-',dir=Path(__file__).resolve().parent) as tmp:
        dirs={}
        for side in ['before','after']:
            tree=getattr(args,side).resolve(); dest=Path(tmp)/side;dest.mkdir();shutil.copytree(tree/'src',dest/'src');(dest/'benchmarks').mkdir();(dest/'benchmarks/dump.rs').write_text(source)
            if args.stress:
                random=dest/'src/random.rs';text=random.read_text();old='let source = SeedSource::new();\n        Self::from_seed(std::array::from_fn(|i| source.hash_one(i)))'
                replacement='static SEED: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(1); let n=SEED.fetch_add(1,std::sync::atomic::Ordering::Relaxed); Self::from_seed([n, n.wrapping_mul(0x9e3779b97f4a7c15), n ^ 0xdeadbeef, n.wrapping_add(42)])'
                assert old in text;random.write_text(text.replace(old,replacement));meta['seed_instrumentation']='initialization seed only; deterministic per-instance counter identical on both sides'
            binary=dest/'dump';subprocess.run(['rustc','--edition=2024','-A','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16',str(dest/'benchmarks/dump.rs'),'-o',str(binary)],check=True)
            dirs[side]=dest/'audio';dirs[side].mkdir()
            meta[side]={'commit':subprocess.check_output(['git','rev-parse','HEAD'],cwd=tree,text=True).strip(),'source_sha256':hashlib.sha256(b''.join(p.relative_to(tree).as_posix().encode()+b'\0'+p.read_bytes() for p in sorted((tree/'src').rglob('*')) if p.is_file())).hexdigest()}
            environment=os.environ.copy()
            library=getattr(args,side+'_lib')
            if library is not None:
                environment['SAMPLE_VSTI_BENCH_LIB']=str(library.resolve());meta[side]['library_sha256']=hashlib.sha256(library.read_bytes()).hexdigest()
            for rate in args.rates:subprocess.run([str(binary),str(dirs[side]),str(rate),str(args.seconds),str(args.block)],check=True,env=environment)
        worst=None
        for file in sorted(dirs['before'].glob('*.f64')):
            a=np.fromfile(file,dtype='<f8').reshape(-1,2);b=np.fromfile(dirs['after']/file.name,dtype='<f8').reshape(-1,2)
            if a.shape!=b.shape or not np.isfinite(b).all() or not np.isfinite(a).all():raise ValueError('invalid audio')
            error=b-a;peak=float(np.max(np.abs(error)));rms=float(np.sqrt(np.mean(error**2)));ref=float(np.sqrt(np.mean(a*a)));name,rate=file.stem.rsplit('-',1)
            error_f32=np.abs(b.astype(np.float32).astype(np.float64)-a.astype(np.float32).astype(np.float64));peak_f32=float(np.max(error_f32))
            item=dict(case=name,rate=int(rate),peak_error=peak,error_dbfs=None if peak==0 else float(20*np.log10(peak)),rms_error=rms,reference_rms=ref,reference_peak=float(np.max(np.abs(a))),relative_peak_error=(peak/float(np.max(np.abs(a)))) if np.any(a) else None,relative_peak_error_f32=(peak_f32/float(np.max(np.abs(a)))) if np.any(a) else None,pass_target=peak<0.001,identical=bool(np.array_equal(a,b)),peak_error_f32=peak_f32,pass_target_f32=peak_f32<0.001,exceeding_samples_f64=int(np.count_nonzero(np.abs(error)>=0.001)),exceeding_samples_f32=int(np.count_nonzero(error_f32>=0.001)),compared_channel_samples=int(a.size))
            item['bit_identical']=bool(np.array_equal(a.view(np.uint64),b.view(np.uint64)))
            item['signed_zero_differences']=int(np.count_nonzero((a==0)&(b==0)&(np.signbit(a)!=np.signbit(b))))
            meta['cases'].append(item)
            if worst is None or peak>worst[0]:
                flat=int(np.argmax(np.abs(error)));at=flat//2;lo=max(0,at-512);hi=min(len(a),at+512);worst=(peak,name,int(rate),lo,a[lo:hi].copy(),b[lo:hi].copy())
    meta['all_pass']=all(x['pass_target'] for x in meta['cases']);meta['all_pass_f32']=all(x['pass_target_f32'] for x in meta['cases']);(args.output/'audio.json').write_text(json.dumps(meta,indent=2,allow_nan=False)+'\n')
    names=sorted(set(x['case'] for x in meta['cases']));fig,ax=plt.subplots(figsize=(12,7));
    for i,rate in enumerate(args.rates):
        items={x['case']:x for x in meta['cases'] if x['rate']==rate};vals=[max(-180,items[n]['error_dbfs'] if items[n]['error_dbfs'] is not None else -180) for n in names];ax.scatter(vals,np.arange(len(names))+(i-(len(args.rates)-1)/2)*.18,label=f'{rate/1000:g} kHz',s=30)
    ax.axvline(-60,color='red',linestyle='--',label='Target: < -60 dBFS');ax.set_yticks(range(len(names)),names);ax.set_xlabel('Maximum absolute sample error (dBFS; exact match shown at -180)');ax.legend();ax.grid(axis='x',alpha=.25);fig.tight_layout();fig.savefig(args.output/'absolute-error.png',dpi=160);plt.close(fig)
    fig,ax=plt.subplots(figsize=(12,7))
    for i,rate in enumerate(args.rates):
        items={x['case']:x for x in meta['cases'] if x['rate']==rate};vals=[max(-180,20*np.log10(items[n]['peak_error_f32'])) if items[n]['peak_error_f32']>0 else -180 for n in names];ax.scatter(vals,np.arange(len(names))+(i-(len(args.rates)-1)/2)*.18,label=f'{rate/1000:g} kHz',s=30)
    ax.axvline(-60,color='red',linestyle='--',label='Target: < -60 dBFS');ax.set_yticks(range(len(names)),names);ax.set_xlabel('Maximum absolute error after float32 conversion (dBFS)');ax.legend();ax.grid(axis='x',alpha=.25);fig.tight_layout();fig.savefig(args.output/'absolute-error-f32.png',dpi=160);plt.close(fig)
    peak,name,rate,lo,a,b=worst;fig,axs=plt.subplots(2,1,figsize=(12,6),sharex=True);t=(np.arange(len(a))+lo)/rate
    axs[0].plot(t,a[:,0],label='Before L');axs[0].plot(t,b[:,0],linestyle='--',label='After L');axs[0].legend();axs[0].set_ylabel('Amplitude');axs[0].set_title(f'Worst error window: {name}, {rate} Hz, max abs error {peak:.6g}')
    for ch in range(2):axs[1].plot(t,b[:,ch]-a[:,ch],label=['Error L','Error R'][ch]);
    axs[1].set_ylabel('Absolute amplitude difference');axs[1].set_xlabel('Time (s)');axs[1].legend();fig.tight_layout();fig.savefig(args.output/'worst-error.png',dpi=160);plt.close(fig)
    print(json.dumps({'all_pass':meta['all_pass'],'all_pass_f32':meta['all_pass_f32'],'worst_peak_f32':max(x['peak_error_f32']for x in meta['cases']),'comparisons':len(meta['cases']),'worst_peak':peak,'worst_case':name}))
if __name__=='__main__':main()
