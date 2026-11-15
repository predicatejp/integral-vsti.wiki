from pathlib import Path
import fcntl,os,struct,json,hashlib
r=Path(__file__).resolve().parent;os.sched_setaffinity(0,set(range(8,16)))
with (r/'measurement.lock').open('a')as gate:
 fcntl.flock(gate,fcntl.LOCK_SH)
 blob=(r/'final-3e802dc/src/oscillator/wavetable.bin').read_bytes();rows=[]
 for platform in ['linux','windows']:
  for label in [f'final-3e802dc0d967-{platform}',f'o26-aligned-table-{platform}']:
   p=r/'binaries'/label/('standard.exe'if platform=='windows'else'standard');raw=p.read_bytes();at=raw.find(blob);assert at>=0;assert raw.find(blob,at+1)<0
   if platform=='windows':
    pe=struct.unpack_from('<I',raw,0x3c)[0];n=struct.unpack_from('<H',raw,pe+6)[0];size=struct.unpack_from('<H',raw,pe+20)[0];opt=pe+24;base=struct.unpack_from('<Q',raw,opt+24)[0]
    sections=[]
    for i in range(n):
     off=opt+size+40*i;name=raw[off:off+8].rstrip(b'\0').decode();vsize,rva,length,file_at=struct.unpack_from('<IIII',raw,off+8);sections.append((name,base+rva,file_at,length))
   else:
    assert raw[:6]==b'\x7fELF\x02\x01';shoff=struct.unpack_from('<Q',raw,40)[0];shsize,shnum,shstrndx=struct.unpack_from('<HHH',raw,58);headers=[struct.unpack_from('<IIQQQQIIQQ',raw,shoff+shsize*i)for i in range(shnum)];strheader=headers[shstrndx];names=raw[strheader[4]:strheader[4]+strheader[5]];sections=[]
    for h in headers:
     name=names[h[0]:].split(b'\0',1)[0].decode();sections.append((name,h[3],h[4],h[5]))
   for name,va,file_at,length in sections:
    if file_at<=at<file_at+length:
     address=va+at-file_at;row=dict(binary=label,platform=platform,table_file_offset=at,section=name,virtual_address=hex(address),mod32=address%32,mod64=address%64,blob_occurrences=1,table_sha256=hashlib.sha256(blob).hexdigest(),file_bytes=len(raw),binary_sha256=hashlib.sha256(raw).hexdigest());rows.append(row);break
   if label.startswith('o26'):assert rows[-1]['mod32']==0
 (r/'results/o26-binary-alignment.json').write_text(json.dumps(rows,indent=2)+'\n');print(json.dumps(rows,indent=2),flush=True)
