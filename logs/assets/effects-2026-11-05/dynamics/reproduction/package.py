#!/usr/bin/env python3
from pathlib import Path
import hashlib,json,tarfile,io
ROOT=Path(__file__).resolve().parents[1];STUDY=ROOT.parent;OUT=ROOT/'reproduction';OUT.mkdir(exist_ok=True)
selected=[]
for p in sorted(ROOT.rglob('*')):
 if not p.is_file():continue
 rel=p.relative_to(ROOT)
 if any(v in rel.parts for v in ['__pycache__','mplconfig','extracted-check']):continue
 if rel.parts[0]=='references'and p.suffix!='.json':continue
 if rel.parts[0]=='reproduction'and p.suffix not in ['.py','.md']:continue
 if p.suffix in ['.rs','.py','.md','.json','.png','.log']or p.name=='LICENSE':selected.append((Path('dynamics')/rel,p))
for name in ['PROTOCOL.md','run_blocks.py','standard_statistics.py','environment.json','audit_confirmations.py','prepare_confirmation.py','confirmation/registration.json']:selected.append((Path('common')/name,STUDY/'common'/name))
for family in ['DX01','DX03','DX04','DX05','DX06','DX07']:
 for suffix in ['plan','performance']:
  relative=Path('common')/'confirmation'/f'{family}-{suffix}.json'
  source=STUDY/relative
  if source.exists()and(suffix=='plan'or json.loads(source.read_text()).get('status')=='complete'):selected.append((relative,source))
manifest={str(name):{'bytes':p.stat().st_size,'sha256':hashlib.sha256(p.read_bytes()).hexdigest()}for name,p in selected}
data={str(p.relative_to(STUDY)):{'bytes':p.stat().st_size,'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'url':'https://github.com/predicatejp/integral-vsti/wiki/assets/effects-2026-11-05/'+p.relative_to(STUDY).as_posix()}for p in sorted((ROOT/'results').rglob('*.npz'))}
(OUT/'manifest.json').write_text(json.dumps(manifest,indent=2)+'\n');(OUT/'audio-data-index.json').write_text(json.dumps(data,indent=2)+'\n')
archive=OUT/'dynamics-reproduction.tar.gz'
with tarfile.open(archive,'w:gz',compresslevel=6)as tar:
 for name,p in selected:tar.add(p,arcname='effects-dynamics/'+name.as_posix(),recursive=False)
 for name in ['manifest.json','audio-data-index.json']:tar.add(OUT/name,arcname='effects-dynamics/dynamics/reproduction/'+name,recursive=False)
print(json.dumps({'files':len(selected),'archive_bytes':archive.stat().st_size,'archive_sha256':hashlib.sha256(archive.read_bytes()).hexdigest(),'audio_files':len(data),'audio_bytes':sum(x['bytes']for x in data.values())}))
