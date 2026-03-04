CONTINUOUS SYSTEM castano

" Version:      1.0
" Abstract:
" Description:  Lorenz demo
" Revision:     1.0
" Author:       filtro
" Created:      1993-05-28

" Inputs and outputs:

" States, derivates and time:

STATE  y1 y2 L   
Der  dy1 dy2 dL 

time t
     



   

 ci=6.4/(1000)

  m=0.085


  R=2.5

  y0=0.01





y1b=-y0/3
  

 Lb=  sqrt(2*ci*m*g)

 ub=R*(y0-y1b)*Lb/ci


   
we=10




   k1=(Lb^2*R + ci^2* m* we^3)/(  ci *Lb)

    k2=(3 *ci*m*we^2)/Lb

 

     k3=( 3 *ci*we - R*y0 + R*y1b)/ci




a00=(ci*k1*Lb - Lb^2*R)/(m*ci^2)


 a11=(k2*Lb)/(ci*m)


a22=(ci^2 *k3*m + ci*m*R*y0 - ci*m*R*y1b)/(m*ci^2)






  y1:-0.0

  y2:0



  ud=-k1*(y1-y1b)-k2*y2-k3*(L-Lb)

   

   uu1=ud+ub

    

  L:.15

  k11=1/(2*ci*m)

  k22=R/ci

   dy1=y2
     dy2=k11*L*L-g
            dL=-k22*(y0-y1)*L+uu1

   
 

   g=6



   END

