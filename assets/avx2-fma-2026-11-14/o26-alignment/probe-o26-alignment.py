from pathlib import Path
import fcntl,os,struct,json,hashlib
r=Path(__file__).resolve().parent;os.sched_setaffinity(0,set(range(8,16)))
with (r/'measurement.lock').open('a')as gate:
 fcntl.flock(gate,fcntl.LOCK_SH)
 blob=(r/'final-3e802dc/src/oscillator/wavetable.bin').read_bytes();rows=[]
 for label in ['final-3e802dc0d967-windows','o25-windows-scalar-f32','a00-windows-baseline']:
  p=r/'binaries'/label/'standard.exe';raw=p.read_bytes();data=blob if label!='a00-windows-baseline'else(r/'baseline/src/oscillator/wavetable.bin').read_bytes();at=raw.find(data);assert at>=0;assert raw.find(data,at+1)<0
  pe=struct.unpack_from('<I',raw,0x3c)[0];assert raw[pe:pe+4]==b'PE\0\0';sections=struct.unpack_from('<H',raw,pe+6)[0];size=struct.unpack_from('<H',raw,pe+20)[0];opt=pe+24;assert struct.unpack_from('<H',raw,opt)[0]==0x20b;base=struct.unpack_from('<Q',raw,opt+24)[0]
  for i in range(sections):
   off=opt+size+40*i;name=raw[off:off+8].rstrip(b'\0').decode();virtual_size,rva,raw_size,file_at=struct.unpack_from('<IIII',raw,off+8)
   if file_at<=at<file_at+raw_size:
    address=base+rva+at-file_at;rows.append(dict(binary=label,table_bytes=len(data),table_file_offset=at,section=name,rva=rva+at-file_at,address=hex(address),mod16=address%16,mod32=address%32,mod64=address%64,binary_sha256=hashlib.sha256(raw).hexdigest()));break
 (r/'results/o26-alignment-before.json').write_text(json.dumps(rows,indent=2)+'\n');print(json.dumps(rows,indent=2),flush=True)
