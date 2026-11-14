from pathlib import Path
import collections,datetime,hashlib,json,re,sys,urllib.parse,xml.etree.ElementTree as ET
W=Path(sys.argv[1]);A=W/'assets/avx2-fma-2026-11-14'
PAGES=sorted(set(W.glob('AVX*.md'))|{W/'Development.md',W/'Instrument-Reference.md'})
ASSETS=sorted(p for p in A.rglob('*')if p.is_file())
record={'started_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'final_commit':'4736ce6233de8d27d269f9c83d611aadffd61627','page_count':len(PAGES),'asset_count':len(ASSETS),'asset_bytes':sum(p.stat().st_size for p in ASSETS),'largest_asset_bytes':max(p.stat().st_size for p in ASSETS),'missing_links':[],'svg_errors':[],'absolute_paths':[],'oversized_assets':[],'binary_or_audio_assets':[],'external_links':set(),'checked_internal_links':0,'svg_count':0}
def local_target(url,source):
 url=url.strip('<>');u=urllib.parse.urlparse(url)
 if u.scheme in ('http','https'):
  if u.netloc not in ('github.com','raw.githubusercontent.com'):return None
  prefix='/predicatejp/integral-vsti/wiki/' if u.netloc=='github.com'else'/wiki/predicatejp/integral-vsti/'
  if not u.path.startswith(prefix):return None
  path=urllib.parse.unquote(u.path[len(prefix):])
 elif u.scheme or url.startswith('#'):return None
 else:path=urllib.parse.unquote(u.path)
 if not path:return None
 p=(W/path)if'/wiki/'in url or u.netloc=='raw.githubusercontent.com'else(source.parent/path)
 if p.is_file():return p
 if not p.suffix and p.with_suffix('.md').is_file():return p.with_suffix('.md')
 return p
for p in PAGES:
 text=p.read_text()
 # URI destinations without title; generated pages use ordinary Markdown links.
 links=re.findall(r'!?\[[^\]\n]*\]\((<[^>]+>|[^\s)]+)(?:\s+"[^"\n]*")?\)',text)
 links+=re.findall(r'^\[[^\]]+\]:\s*(\S+)',text,re.M)
 for u in links:
  t=local_target(u,p)
  if t is None:
   if u.startswith(('https://','http://')):record['external_links'].add(u)
   continue
  record['checked_internal_links']+=1
  if not t.is_file():record['missing_links'].append({'page':p.relative_to(W).as_posix(),'link':u,'target':t.relative_to(W).as_posix()if t.is_relative_to(W)else str(t)})
for p in PAGES+ASSETS:
 if p.suffix.lower()in('.bin','.zip','.wav','.flac','.mp3','.raw','.exe','.dll','.so','.pdb','.o','.obj','.lib','.a'):record['binary_or_audio_assets'].append(p.relative_to(W).as_posix())
 if p.stat().st_size>1024*1024:record['oversized_assets'].append({'path':p.relative_to(W).as_posix(),'bytes':p.stat().st_size})
 try:text=p.read_text()
 except UnicodeDecodeError:continue
 found=sorted(set(re.findall(r'(?:/home/[A-Za-z0-9._-]+[^\s"\'<>]+|/Users/[A-Za-z0-9._-]+[^\s"\'<>]+|/tmp/(?:integral|sample-vsti)[^\s"\'<>]+|[A-Z]:\\Users\\[^\s"\'<>]+)',text)))
 found=sorted(set(found+re.findall(r'''(?i)\b[A-Z]:(?:\\+|/)(?:users|tmp)(?:\\+|/)[^\s"'<>]+''',text)))
 if found:record['absolute_paths'].append({'path':p.relative_to(W).as_posix(),'matches':found[:12],'count':len(found)})
 if p.suffix=='.svg':
  record['svg_count']+=1
  try:ET.fromstring(text)
  except ET.ParseError as e:record['svg_errors'].append({'path':p.relative_to(W).as_posix(),'error':str(e)})
record['external_links']=sorted(record['external_links']);record['finished_utc']=datetime.datetime.now(datetime.timezone.utc).isoformat()
Path(sys.argv[2]).write_text(json.dumps(record,ensure_ascii=False,indent=2)+'\n')
print(json.dumps({k:v for k,v in record.items()if k!='external_links'},ensure_ascii=False,indent=2))
