import argparse,json,math,os
from pathlib import Path
p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);p.add_argument('--plot',action='store_true');a=p.parse_args();a.output.mkdir(parents=True,exist_ok=True)
poly=1.2156904837434499e-6;hermite=4*(1/64)**3/81;factor=32*10**(12/20);rounding=2**-17;approx=(poly+hermite)*factor;total=approx+rounding
j={'scope':'analytic function error budget plus final binary32 rounding; not a bound on every intermediate binary64 operation','polynomial_continuous_error':poly,'baseline_hermite_error_bound':hermite,'voices':32,'maximum_master_db':12,'maximum_summed_gain':factor,'analytic_f64_error_budget':approx,'f32_combined_rounding_for_magnitude_below_128':rounding,'combined_budget':total,'target':0.001,'margin_factor':0.001/total,'conservative_magnitude':factor*(1+poly+hermite)};(a.output/'budget.json').write_text(json.dumps(j,indent=2)+'\n');print(json.dumps(j))
if a.plot:
 os.environ.setdefault('MPLCONFIGDIR',str(a.output/'.mplconfig'))
 import matplotlib
 matplotlib.use('Agg')
 import matplotlib.pyplot as plt
 fig,ax=plt.subplots(figsize=(11,3.6));ax.barh([1],[approx],height=.45,color='#26887e',label='Analytic P5 + Hermite error');ax.barh([1],[rounding],left=[approx],height=.45,color='#e4b34a',label='Final float32 rounding (both outputs)');ax.barh([0],[.0001621246337890625],height=.45,color='#5778b4',label='Measured maximum float32 error (174 cases)');ax.axvline(.001,color='#b73535',linestyle='--',label='0.001 target');ax.set_yticks([0,1],['Measured','Error budget']);ax.set_xlabel('Maximum absolute sample error');ax.set_xlim(0,.00108);ax.grid(axis='x',alpha=.2);ax.legend(loc='upper center',bbox_to_anchor=(.5,1.45),ncol=2);fig.tight_layout(rect=(0,0,1,.89));fig.savefig(a.output/'error-budget.png',dpi=160);plt.close(fig)
