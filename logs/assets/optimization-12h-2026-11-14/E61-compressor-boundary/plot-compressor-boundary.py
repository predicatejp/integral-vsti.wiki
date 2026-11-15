from pathlib import Path
import csv
import matplotlib
matplotlib.use('Agg')
import matplotlib.pyplot as plt
r=Path('<experiment>/results'); rows=list(csv.DictReader((r/'effects-e61-compressor-boundary.csv').open()))
x=list(range(1,len(rows)+1)); before=[float(a['before']) for a in rows]; after=[float(a['after'])for a in rows];error=[float(a['absolute_error'])for a in rows]
fig,ax=plt.subplots(1,2,figsize=(10,3.6),layout='constrained')
ax[0].plot(x,before,'o-',label='Original log10');ax[0].plot(x,after,'x-',label='Candidate log2');ax[0].set_ylabel('Output amplitude');ax[0].legend();ax[0].grid(alpha=.25)
ax[1].semilogy(x,error,'o-',color='#b63b32',label='Absolute error');ax[1].axhline(1e-4,color='black',ls='--',label='1e-4 limit');ax[1].legend();ax[1].set_ylabel('Absolute error');ax[1].grid(alpha=.25)
for a in ax:a.set_xlabel('First 20 failing boundary cases')
fig.suptitle('Compressor log2: tiny positive Knee amplifies level rounding')
fig.text(.01,-.06,'Knee=1e-200; attack/release=0; ratio=4; input=lower threshold + 1..4 ULP.\nFull sweep: 23,260 / 400,004 cases exceed 1e-4; maximum error 0.49179. FTZ/DAZ enabled.',fontsize=9)
fig.savefig(r/'effects-e61-compressor-boundary.svg',bbox_inches='tight')
