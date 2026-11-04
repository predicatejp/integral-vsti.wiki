"""Compare Linux text and referenced constant bytes: BEFORE AFTER OUTPUT_DIRECTORY."""
import sys
from pathlib import Path
import re
import struct
import subprocess
import json

OUT = Path(sys.argv[3])
OUT.mkdir(parents=True, exist_ok=True)


def sections(binary):
    off = struct.unpack_from('<Q', binary, 40)[0]
    stride, count, names = struct.unpack_from('<HHH', binary, 58)
    ss = [struct.unpack_from('<IIQQQQIIQQ', binary, off+i*stride) for i in range(count)]
    strings = binary[ss[names][4]:ss[names][4]+ss[names][5]]
    return {strings[s[0]:].split(b'\0')[0].decode(): s for s in ss}


def instructions(path):
    text = subprocess.check_output(['objdump', '-d', '--no-show-raw-insn', '-Mintel', str(path)], text=True)
    result = {}
    for line in text.splitlines():
        m = re.match(r'\s*([0-9a-f]+):\s*(.+)', line)
        if m:
            result[int(m[1], 16)] = m[2]
    return result


before = Path(sys.argv[1])
after = Path(sys.argv[2])
a, b = before.read_bytes(), after.read_bytes()
sa, sb = sections(a), sections(b)
ia, ib = instructions(before), instructions(after)


def read(binary, ss, address, size):
    for s in ss.values():
        if s[1] != 8 and s[3] <= address and address+size <= s[3]+s[5]:
            at = s[4] + address - s[3]
            return binary[at:at+size]
    return None


start, end = sa['.text'][3], sa['.text'][3]+sa['.text'][5]
differences = []
for address in sorted(ia):
    if not start <= address < end:
        continue
    x, y = ia[address], ib.get(address, '<absent>')
    xcode, ycode = x.split('#')[0].strip(), y.split('#')[0].strip()
    clean = lambda text: re.sub(r'\s*<[^>]*>', '', text)
    if clean(xcode) == clean(ycode):
        continue
    item = {'address': hex(address), 'before': x, 'after': y}
    normal = lambda text: re.sub(r'\[rip[+-]0x[0-9a-f]+\]', '[rip+RELOC]', clean(text))
    if normal(xcode) == normal(ycode):
        xa = int(x.split('#')[1].strip().split()[0], 16)
        ya = int(y.split('#')[1].strip().split()[0], 16)
        size = next((n for label, n in [('XMMWORD', 16), ('QWORD', 8), ('DWORD', 4), ('WORD', 2), ('BYTE', 1)] if label+' PTR' in xcode), 16)
        xd, yd = read(a, sa, xa, size), read(b, sb, ya, size)
        item.update(kind='RIP relocation', target_before=hex(xa), target_after=hex(ya), read_size=size, target_bytes_same=xd == yd, before_bytes=xd.hex() if xd else None, after_bytes=yd.hex() if yd else None)
    else:
        item['kind'] = 'other'
    differences.append(item)
result = {'same_instruction_addresses': set(x for x in ia if start <= x < end) == set(x for x in ib if start <= x < end), 'differences': differences, 'counts': {'total_instructions_changed': len(differences), 'RIP_relocation_same_data': sum(x.get('kind') == 'RIP relocation' and x['target_bytes_same'] for x in differences), 'RIP_relocation_different_data': sum(x.get('kind') == 'RIP relocation' and not x['target_bytes_same'] for x in differences), 'other': sum(x['kind'] == 'other' for x in differences)}}
(OUT/'linux-text-instructions.json').write_text(json.dumps(result, indent=2)+'\n')
print(json.dumps({'counts': result['counts'], 'remaining': [x for x in differences if not x.get('target_bytes_same')]}, indent=2))
