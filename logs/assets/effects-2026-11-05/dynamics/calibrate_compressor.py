#!/usr/bin/env python3
from pathlib import Path
import json,subprocess,tempfile,hashlib
import numpy as np
ROOT=Path(__file__).resolve().parent;BIN=ROOT/'compressor-followup'/'dynamics-bench';OUT=ROOT/'results'/'compressor-followup';OUT.mkdir(parents=True,exist_ok=True)
FS=48000;frames=FS*2;t=np.arange(frames)/FS;value=10**(-6/20)*np.sin(2*np.pi*1000*t);x=np.column_stack((value,value));target=np.sqrt(np.mean(x[-FS//2:]**2))*10**(-6/20);methods=['peaklog','peaklinear','rmsiir','rmswindow','gainlinear','decoupled'];rows=[]
with tempfile.TemporaryDirectory(dir=OUT)as d:
 d=Path(d);x.astype('<f8').tofile(d/'input')
 for method in methods:
  iterations=[];lo=-48.;hi=0.
  for iteration in range(32):
   threshold=(lo+hi)/2;cmd=[str(BIN),'render',f'comp.{method}.max.calibrate',str(FS),str(d/'input'),str(d/'output'),str(d/'gain'),str(threshold),'4','6','10','100','-1','0','0'];subprocess.check_output(cmd);y=np.fromfile(d/'output',dtype='<f8').reshape(-1,2);rms=float(np.sqrt(np.mean(y[-FS//2:]**2)));iterations.append({'threshold_db':threshold,'output_rms':rms});
   if rms<target:lo=threshold
   else:hi=threshold
  rows.append({'method':method,'threshold_db':threshold,'output_rms':rms,'target_rms':float(target),'target_reduction_db':6,'error_db':float(20*np.log10(rms/target)),'iterations':iterations})
record={'condition':{'rate':FS,'frequency':1000,'input_peak_dbFS':-6,'ratio':4,'knee_db':6,'attack_ms':10,'release_ms':100,'rms_iir_ms':10,'rms_window_ms':20,'link':'max','settle_s':1.5,'measurement_s':.5,'search_steps':32},'binary_sha256':hashlib.sha256(BIN.read_bytes()).hexdigest(),'methods':rows};(OUT/'calibration.json').write_text(json.dumps(record,indent=2)+'\n');print(json.dumps([{k:v for k,v in r.items()if k!='iterations'}for r in rows]))
