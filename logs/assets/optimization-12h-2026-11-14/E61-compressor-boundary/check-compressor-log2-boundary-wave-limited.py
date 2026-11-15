from pathlib import Path
import subprocess,json,hashlib,csv,math
r=Path('<experiment>');p=r/'compressor-log2-boundary-wave.rs';b=r/'compressor-log2-boundary-wave-limited'
flags=['--edition=2024','-D','warnings','-C','opt-level=3','-C','codegen-units=16']
subprocess.run(['rustc',*flags,str(p),'-o',str(b)],check=True)
run=subprocess.run([str(b)],capture_output=True,text=True,check=True)
csvpath=r/'results/effects-e61-compressor-boundary-wave-limited.csv';csvpath.write_text(run.stdout);(r/'results/effects-e61-compressor-boundary-wave-limited.log').write_text(run.stderr)
rows=list(csv.DictReader(run.stdout.splitlines()));meta={'kind':'E61 repeated known boundary input','frames':128,'threshold_normalized':.00006,'input':1.00041455121935557e-3,'knee_db':1e-200,'ratio':4,'attack_ms':0,'release_ms':0,'makeup_db':0,'mix':1,'nonzero_frames':'16..111 inclusive','flags':flags,'rustc':subprocess.check_output(['rustc','-vV'],text=True),'probe_sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'binary_sha256':hashlib.sha256(b.read_bytes()).hexdigest(),'csv_sha256':hashlib.sha256(csvpath.read_bytes()).hexdigest(),'implementations':{}}
for side,tree in [('before','snapshots/c23-delay-feedback'),('after','effects-c23-compressor-linux-log2')]:
 path=r/tree;meta['implementations'][side]={'commit':subprocess.check_output(['git','-c','gc.auto=0','-c','maintenance.auto=false','-C',str(path),'rev-parse','HEAD'],text=True).strip(),'compressor_source_sha256':hashlib.sha256((path/'src/compressor.rs').read_bytes()).hexdigest()}
for dtype,column in [('f64','error'),('f32','error_f32')]:
 err=[float(row[column])for row in rows];meta[dtype]={'peak':max(abs(e)for e in err),'rms':math.sqrt(sum(e*e for e in err)/len(err))}
(r/'results/effects-e61-compressor-boundary-wave-limited.metadata.json').write_text(json.dumps(meta,indent=2)+'\n');print(run.stderr)
