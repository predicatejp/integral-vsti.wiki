from pathlib import Path
import argparse,hashlib,json,shutil,subprocess,tempfile
p=argparse.ArgumentParser();p.add_argument('--baseline',type=Path,required=True);p.add_argument('--output',type=Path,required=True);a=p.parse_args();root=Path(__file__).resolve().parent;mapping=json.loads((root/'source-mapping.json').read_text());result=[]
def digest(directory):
 h=hashlib.sha256()
 for f in sorted((directory/'src').rglob('*')):
  if f.is_file():h.update(f.relative_to(directory).as_posix().encode()+b'\0');h.update(f.read_bytes())
 return h.hexdigest()
for name,m in mapping.items():
 with tempfile.TemporaryDirectory()as t:
  dest=Path(t);shutil.copytree(a.baseline/'src',dest/'src');before=digest(dest);assert before=='1e56218974cbd2680ad5ed6cfa97fad1287949ef8fd34b3b191a90d558e5bb4c'
  subprocess.run(['git','apply',str(root/m['candidate_patch'])],cwd=dest,check=True);after=digest(dest);assert after==m['reproduction_source_sha256'];assert hashlib.sha256((root/m['harness']).read_bytes()).hexdigest()==m['harness_sha256'];result.append({'experiment':name,'reproduction_source_sha256':after,'matches_recorded_measurement':after==m['measured_source_sha256'],'harness_matches':True})
a.output.parent.mkdir(parents=True,exist_ok=True);a.output.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2))
