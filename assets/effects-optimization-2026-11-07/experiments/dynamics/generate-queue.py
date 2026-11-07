from pathlib import Path
r=Path(__file__).resolve().parent
for variant in ['queue_wrap_scaled','queue_wrap_scaled_exp2gain','queue_wrap_scaled_u8_exp2all']:
 s=(r/'limiter'/f'{variant}.rs').read_text()
 s=s.replace('    /// queue先頭と有効要素数。\n    head: usize,\n    length: usize,','    /// queue先頭と次の追加位置。256スロットに最大241要素を保持する。\n    head: usize,\n    tail: usize,').replace('                length: 0,','                tail: 0,').replace('        self.state.length = 0;','        self.state.tail = 0;')
 s=s.replace('self.state.length > 0','self.state.head != self.state.tail').replace('            self.state.length -= 1;\n        }\n        while','        }\n        while')
 s=s.replace('let tail = (self.state.head + self.state.length - 1) & (QUEUE - 1);','let tail = self.state.tail.wrapping_sub(1) & (QUEUE - 1);').replace('            self.state.length -= 1;','            self.state.tail = tail;').replace('        let tail = (self.state.head + self.state.length) & (QUEUE - 1);','        let tail = self.state.tail;').replace('        self.state.length += 1;','        self.state.tail = (tail + 1) & (QUEUE - 1);')
 (r/'limiter'/f'{variant}_headtail.rs').write_text(s)
