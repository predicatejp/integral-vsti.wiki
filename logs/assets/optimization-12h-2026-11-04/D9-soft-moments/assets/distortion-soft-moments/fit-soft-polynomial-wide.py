from pathlib import Path
import json,math
import numpy as np
from numpy.polynomial import Chebyshev,Polynomial
out=[]
for radius in [.6,.75,1.0,1.25,1.5]:
 for degree in [5,7,9,11]:
  nodes=np.cos(np.pi*(np.arange(4096)+.5)/4096)
  coef=np.polynomial.chebyshev.chebfit(nodes,np.tanh(radius*nodes),degree)
  coef[::2]=0
  power=Chebyshev(coef).convert(kind=Polynomial).coef
  physical=[float(x/radius**i) for i,x in enumerate(power)]
  x=np.linspace(-radius,radius,1000001);approx=np.polynomial.polynomial.polyval(x,physical);error=np.abs(approx-np.tanh(x));peak=float(error.max());worst=float(x[np.argmax(error)])
  dx=2*radius/1000000
  derivative=np.polynomial.polynomial.polyval(x,[i*physical[i] for i in range(1,len(physical))])-(1-np.tanh(x)**2)
  derivative_grid=float(np.max(np.abs(derivative)))
  second_bound=sum(i*(i-1)*abs(physical[i])*radius**(i-2) for i in range(2,len(physical)))+4/(3*math.sqrt(3))
  upper=peak+(derivative_grid+second_bound*dx/2)*dx/2
  out.append(dict(continuous_curve_error_bound=upper,derivative_error_grid=derivative_grid,second_derivative_bound=second_bound,radius=radius,degree=degree,coefficients=physical,max_curve_error=peak,worst_input=worst,voice32_master12_bound=peak*32*10**(.6),with_baseline_hermite_bound=(peak+4*(1/64)**3/81)*32*10**(.6)))
  print(radius,degree,physical[1::2],peak,peak*32*10**.6)
Path(__file__).with_name('polynomial-fit-wide.json').write_text(json.dumps({'method':'Chebyshev projection at 4096 Gauss-Chebyshev nodes, odd coefficients; dense validation 1000001 points','numpy':np.__version__,'cases':out},indent=2)+'\n')
