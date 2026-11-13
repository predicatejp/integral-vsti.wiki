from pathlib import Path
import subprocess,json,hashlib,datetime
r=Path('<experiment>'); tree=r/'snapshots/c32-adaa-cells'
head=(tree/'benchmarks/standard.rs').read_text().split('\nuse std::')[0]
p=r/'review-c32-core.rs';p.write_text(head.replace('../src/',str(tree/'src')+'/')+'\n'+(r/'review-c32-core-driver.rs').read_text())
b=r/'review-c32-core'
flags=['--edition=2024','--test','-D','warnings','-C','opt-level=2','-C','codegen-units=16']
start=datetime.datetime.now(datetime.UTC).isoformat()
subprocess.run(['rustc',*flags,str(p),'-o',str(b)],check=True)
run=subprocess.run([str(b),'review_','--nocapture','--test-threads=1'],capture_output=True,text=True,check=True)
print(run.stdout);print(run.stderr)
log=r/'results/c32-core-review-tests.log';log.write_text(run.stdout+run.stderr)
h=hashlib.sha256()
for f in sorted((tree/'src').rglob('*')):
 if f.is_file():h.update(f.relative_to(tree).as_posix().encode()+b'\0');h.update(f.read_bytes())
meta={'kind':'Independent C32 core state and safety review','commit':subprocess.check_output(['git','-c','gc.auto=0','-c','maintenance.auto=false','-C',str(tree),'rev-parse','HEAD'],text=True).strip(),'source_sha256':h.hexdigest(),'probe_sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'driver_sha256':hashlib.sha256((r/'review-c32-core-driver.rs').read_bytes()).hexdigest(),'binary_sha256':hashlib.sha256(b.read_bytes()).hexdigest(),'rustc':subprocess.check_output(['rustc','-vV'],text=True),'flags':flags,'started_utc':start,'finished_utc':datetime.datetime.now(datetime.UTC).isoformat(),'tests':2,'mask_pairs':4096,'mask_field_comparisons':4096*134,'mask_range_comparisons':4096*134,'cache_frames':48*(0+1+2+7+31+32)*4,'bit_differences':0,'result':'passed'}
(r/'results/c32-core-review-tests.json').write_text(json.dumps(meta,indent=2)+'\n')
