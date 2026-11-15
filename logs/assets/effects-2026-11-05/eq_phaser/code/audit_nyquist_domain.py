#!/usr/bin/env python3
"""Numerical-domain audit of the existing, direct Orfanidis formula evaluator."""
from analyze import *
import resource
resource.setrlimit(resource.RLIMIT_CORE,(0,0))
def main():
 gains=[0.]+[sign*g for g in[12.,1.,.1,.001,1e-6,1e-9,1e-12,1e-14,1e-16]for sign in[-1,1]];rows=[]
 plan={'rates':[44100,48000,96000],'centers_hz':[20,80,1000,8000,16000,20000,'0.49*sample_rate'],'quality_values':[.5,1,4,10],'extra_width':'0.99*(Nyquist-center^2/Nyquist)','gain_db':gains,'validity':'positive analog half-gain upper edge below Nyquist; formula evaluator unchanged','scope':'coefficient calculation and frozen response only; not a CPU benchmark'};save_json('eq-nyquist-domain-plan.json',plan)
 for rate in plan['rates']:
  for center in sorted(set([20.,80.,1000.,8000.,16000.,20000.,.49*rate])):
   limit=rate/2-center*center/(rate/2);widths=[(f'Q{q:g}',center/q)for q in plan['quality_values']if center/q<limit];widths.append(('edge99',.99*limit))
   for width_name,width in widths:
    upper=.5*(width+np.hypot(width,2*center));margin=rate/2-upper
    for gain in gains:
     row={'rate':rate,'center_hz':center,'width_name':width_name,'bandwidth_hz':width,'gain_db':gain,'analog_upper_half_gain_edge_hz':upper,'margin_below_nyquist_hz':margin}
     result=subprocess.run([str(ROOT/'local-sources/nyquist'),str(rate),str(center),str(width),str(gain)],text=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE)
     if result.returncode:
      lines=[line for line in result.stderr.splitlines()if line and not line.startswith('note:')];row.update(status='formula_rejected',returncode=result.returncode,diagnostic=' | '.join(lines[:3]));rows.append(row);continue
     c=json.loads(result.stdout);b=np.array(c['b']);a=np.array(c['a']);poles=np.roots(a);radius=float(max(abs(poles)));freq=np.r_[0.,center,rate/2,np.geomspace(20,rate/2,512)];z=np.exp(-2j*np.pi*freq/rate)
     with np.errstate(divide='ignore',invalid='ignore'):H=(b[0]+b[1]*z+b[2]*z*z)/(a[0]+a[1]*z+a[2]*z*z);db=20*np.log10(abs(H))
     A=10**(gain/40);s=1j*(rate/2)/center;q=center/width;target=(s*s+A/q*s+1)/(s*s+s/(A*q)+1);target_db=float(20*np.log10(abs(target)));finite=bool(np.all(np.isfinite(H)))
     row.update(status='finite'if finite else'nonfinite_response',coefficients=c,pole_radius=radius,stable=radius<1.,dc_db=float(db[0])if np.isfinite(db[0])else None,center_error_db=float(db[1]-gain)if np.isfinite(db[1])else None,nyquist_error_db=float(db[2]-target_db)if np.isfinite(db[2])else None,max_grid_magnitude_db=float(np.nanmax(db)),min_grid_magnitude_db=float(np.nanmin(db)));rows.append(row)
  print('completed',rate,flush=True)
 save_json('eq-nyquist-domain.json',rows)
 fig,axes=plt.subplots(1,2,figsize=(12,5));magnitudes=sorted(set(abs(g)for g in gains if g))
 for ri,rate in enumerate(plan['rates']):
  fail=[];errors=[]
  for magnitude in magnitudes:
   selected=[r for r in rows if r['rate']==rate and abs(r['gain_db'])==magnitude];fail.append(100*sum(r['status']!='finite'or not r.get('stable',False)for r in selected)/len(selected));valid=[abs(r['center_error_db'])for r in selected if r['status']=='finite'and r['center_error_db']is not None];errors.append(max(valid)if valid else np.nan)
  axes[0].semilogx(magnitudes,fail,marker='o',color=COLORS[ri],label=f'{rate/1000:g}kHz');axes[1].loglog(magnitudes,errors,marker='o',color=COLORS[ri],label=f'{rate/1000:g}kHz')
 axes[0].set(xlabel='Absolute requested gain (dB)',ylabel='Rejected / nonfinite / unstable cases (%)',title='Valid mathematical bandwidth domain; direct f64 formulas');axes[1].set(xlabel='Absolute requested gain (dB)',ylabel='Maximum center-gain error (dB)',title='Finite returned coefficients only')
 for ax in axes:ax.legend();ax.grid(alpha=.25)
 fig.suptitle('Nyquist-matched Bell: numerical behavior near0dB and bandwidth endpoints\n3rates / 7centers / Q0.5,1,4,10 when valid + 99% bandwidth boundary; no formula changes');fig.tight_layout();fig.savefig(ROOT/'figures/eq-nyquist-numerical-domain.png');plt.close(fig)
 print(json.dumps({'cases':len(rows),'rejected':sum(r['status']!='finite'for r in rows),'unstable':sum(not r.get('stable',True)for r in rows),'max_center_error_db':max(abs(r.get('center_error_db')or 0)for r in rows)},indent=2))
if __name__=='__main__':main()
