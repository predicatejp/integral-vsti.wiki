from pathlib import Path
p=Path(__file__).resolve().parent
s=(p/'make_long_lfo.py').read_text()
s=s.replace("mods=[('chorus','base'),('chorus','lfo_cubic'),('phaser','base'),('phaser','lfo_cubic'),('phaser','frequency_scale')]","mods=[('chorus','base'),('chorus','lfo_series'),('phaser','base'),('phaser','lfo_series')]")
s=s.replace('lfo_cubic','lfo_series')
s=s.replace('("phaser","frequency_scale")=>run::<phaser_base::Phaser,phaser_frequency_scale::Phaser>("phaser",fs,rate,variable,seconds),','')
s=s.replace("(p/'long_lfo.rs')","(p/'long_series.rs')")
exec(compile(s,str(p/'make_long_series.py'),'exec'))
r=(p/'run_long.py').read_text().replace('long-lfo-results','long-series-results').replace("('chorus','lfo_cubic'),('phaser','lfo_cubic'),('phaser','frequency_scale')","('chorus','lfo_series'),('phaser','lfo_series')").replace("str(p/'long_lfo')","str(p/'long_series')")
(p/'run_long_series.py').write_text(r)
