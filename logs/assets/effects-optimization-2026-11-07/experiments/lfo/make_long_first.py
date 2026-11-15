from pathlib import Path
p=Path(__file__).resolve().parent
s=(p/'make_long_lfo.py').read_text()
s=s.replace("mods=[('chorus','base'),('chorus','lfo_cubic'),('phaser','base'),('phaser','lfo_cubic'),('phaser','frequency_scale')]","mods=[(fx,v) for fx in ['chorus','flanger','phaser'] for v in ['base','first']]")
s=s.replace("'time_ms:20.0,depth_ms:2.0,' if fx=='chorus' else 'center_hz:1000.0,depth_cents:1200.0,feedback:0.5,'","'time_ms:20.0,depth_ms:2.0,' if fx=='chorus' else 'time_ms:2.5,depth_ms:0.5,feedback:0.5,' if fx=='flanger' else 'center_hz:1000.0,depth_cents:1200.0,feedback:0.5,'")
old='''("chorus","lfo_cubic")=>run::<chorus_base::Chorus,chorus_lfo_cubic::Chorus>("chorus",fs,rate,variable,seconds),
("phaser","lfo_cubic")=>run::<phaser_base::Phaser,phaser_lfo_cubic::Phaser>("phaser",fs,rate,variable,seconds),
("phaser","frequency_scale")=>run::<phaser_base::Phaser,phaser_frequency_scale::Phaser>("phaser",fs,rate,variable,seconds),'''
new='\n'.join(f'("{fx}","first")=>run::<{fx}_base::{fx.title()},{fx}_first::{fx.title()}>("{fx}",fs,rate,variable,seconds),' for fx in ['chorus','flanger','phaser'])
assert old in s;s=s.replace(old,new).replace("(p/'long_lfo.rs')","(p/'long_first.rs')")
exec(compile(s,str(p/'make_long_first.py'),'exec'))
r=(p/'run_long.py').read_text().replace('long-lfo-results','long-first-results').replace("('chorus','lfo_cubic'),('phaser','lfo_cubic'),('phaser','frequency_scale')","('chorus','first'),('flanger','first'),('phaser','first')").replace("str(p/'long_lfo')","str(p/'long_first')")
(p/'run_long_first.py').write_text(r)
