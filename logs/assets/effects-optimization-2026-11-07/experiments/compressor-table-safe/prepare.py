from pathlib import Path
import json,math,subprocess,hashlib
D=Path(__file__).resolve().parent;R=D.parent.parent
first=(R/'round1/source/compressor/src/compressor.rs').read_text()
log='''
// peakはlower_gainより大きい有限の正規数。仮数を256区間で線形補間する。
fn table_ln(x: f64) -> f64 {
    let bits = x.to_bits();
    let exponent = ((bits >> 52) & 0x7ff) as i32 - 1023;
    let index = ((bits >> 44) & 255) as usize;
    let fraction = (bits & ((1_u64 << 44) - 1)) as f64 * (1.0 / ((1_u64 << 44) as f64));
    LN_TABLE[index] + fraction * (LN_TABLE[index + 1] - LN_TABLE[index])
        + f64::from(exponent) * std::f64::consts::LN_2
}
'''
exp='''
// 圧縮による非負減衰だけを受け取る。ratio<=20のため有限入力でx<1000。
fn table_attenuation(x: f64) -> f64 {
    let exponent = x as i32;
    let scaled = (x - f64::from(exponent)) * 256.0;
    let index = scaled as usize;
    let fraction = scaled - index as f64;
    let unit = EXP_TABLE[index] + fraction * (EXP_TABLE[index + 1] - EXP_TABLE[index]);
    unit * f64::from_bits(((1023 - exponent) as u64) << 52)
}
'''
rows=[];record=[]
for name,use_ln,use_exp in [('ln',True,False),('exp',False,True),('both',True,True)]:
 s=first.replace('let over = (20.0 * std::f64::consts::LOG10_E) * peak.ln() - p.threshold_db;', 'let over = ((20.0 * std::f64::consts::LOG10_E) * peak.ln() - p.threshold_db).max(-p.knee_db * 0.5);')
 if use_ln:
  assert s.count('peak.ln()')==1;s=s.replace('peak.ln()','table_ln(peak)')
  s+=log+'\nconst LN_TABLE: [f64; 257] = [\n'+',\n'.join(repr(math.log1p(i/256)) for i in range(257))+'\n];\n'
 if use_exp:
  needle='(-self.state.reduction_db * (std::f64::consts::LOG2_10 / 20.0)).exp2()';assert s.count(needle)==1
  s=s.replace(needle,'table_attenuation(self.state.reduction_db * (std::f64::consts::LOG2_10 / 20.0))')
  s+=exp+'\nconst EXP_TABLE: [f64; 257] = [\n'+',\n'.join(repr(2**(-i/256)) for i in range(257))+'\n];\n'
 d=D/name;d.mkdir(exist_ok=True);(d/'compressor.rs').write_text(s)
 for kind in ['standard','unit']:
  template=(R/f'round1/{kind}-after/{kind}-compressor.rs').read_text()
  p=d/f'{kind}-compressor.rs';p.write_text(template.replace(str(R/'round1/source/compressor/src/compressor.rs'),str(d/'compressor.rs')))
  subprocess.run(['rustc','--edition=2024','-D','warnings','-C','opt-level=3','-C','panic=abort','-C','codegen-units=16',str(p),'-o',str(p.with_suffix(''))],check=True)
 names=['off/sine-mono','on/sine-mono','off/saw-chords','on/saw-chords','on/slow-pad','on/idle-pad','fx/auto-threshold','fx/auto-makeup','fx/auto-mix']
 for case in names:
  rows.append({'name':f'{name}/standard/{case}',**{side:{'binary':str(p.relative_to(R)),'args':['48000','256','4',case,'{burn}']} for side,p in [('before',R/'round1/standard-after/standard-compressor'),('after',d/'standard-compressor')]}})
 for mode in ['off','fixed']:
  rows.append({'name':f'{name}/unit/{mode}',**{side:{'binary':str(p.relative_to(R)),'args':[mode,'{burn}','round1/unit-input.f64']} for side,p in [('before',R/'round1/unit-after/unit-compressor'),('after',d/'unit-compressor')]}})
 record.append({'name':name,'source_sha256':hashlib.sha256(s.encode()).hexdigest(),'table_bytes':257*8*(use_ln+use_exp)})
(D/'sources.json').write_text(json.dumps(record,indent=2)+'\n')
(D/'plan.json').write_text(json.dumps({'purpose':'Compressor ln/exp2の256区間線形テーブルを個別・両方で比較。初回候補を基準としStateや既存の時間係数計算は変えない。','blocks':10,'burn_in_ms':100,'cooldown_seconds':5,'seed':2026110719,'cpu':2,'cases':rows},indent=2)+'\n')
s=(R/'experiments/dynamics/harness-template.rs').read_text();s=s.replace('#![allow(dead_code)]','#![allow(dead_code, unused_macros)]')
mods='comp!(compressor_baseline,"'+str(R/'before/compressor/src/compressor.rs')+'");\n'
dispatch=''
for name in ['ln','exp','both']:
 mods+=f'comp!(compressor_{name},"{D/name}/compressor.rs");\n'
 dispatch+=f'"{name}" => error::<compressor_{name}::Compressor, compressor_baseline::Compressor>(variant,false),\n'
s=s.replace('// MODULES',mods).replace('// DISPATCH',dispatch).replace('let mode=&args[1];','let _mode=&args[1];').replace('let case=args.get(3)','let _case=args.get(3)');(D/'accuracy.rs').write_text(s)
subprocess.run(['rustc','--edition=2024','-C','opt-level=3','-C','panic=abort',str(D/'accuracy.rs'),'-o',str(D/'accuracy')],check=True)
print('prepared',len(rows),'pairs',flush=True)
