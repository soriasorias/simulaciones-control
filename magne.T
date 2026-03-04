CONTINUOUS SYSTEM castano

" Version:      1.0
" Abstract:
" Description:  Lorenz demo
" Revision:     1.0
" Author:       filtro
" Created:      1993-05-28

" Inputs and outputs:

" States, derivates and time:

STATE  y1 y2 L   ys1  ys2 Ls   q1 q2 q3   q4 e1 e2 e3  e4         v1  v2  v3  v4
Der  dy1 dy2 dL dys1 dys2 dLs  dq1 dq2 dq3   dq4 de1 de2 de3 de4 dv1 dv2 dv3 dv4

time t
     



      
         


   

 ci=6.4/(1000)

  m=0.085


  R=2.5

  y0=0.01






      kk1=1/(2*ci*m)
        kk2=R/ci

  ub=Lb*y0*k2

 Lb=  sqrt(2*ci*m*g)

k1=1
k2=0.01

wi=10+t
L1=wi^4
L2=4*wi^3
L3=6*wi^2
L4=4*wi

ep=0.5

    gii=t*3.14/(2*ep)

Sf= if t>ep then 1 else  sin(gii)^4 
   
we=1.2
kp1=3*we
kp2=3*we^2
kp3=we^3

kpp=we^2
kdd=2*we





  y1:-0.01

  y2:.2

 ys1:.005

   Ls:0.5
   

   

    

  L:.4

   dy1=y2
     dy2=k1*L*L-g
            dL=-k2*(y0-y1)*L+u1


Ft=-k2*(y0-y1)*L



    u1=v/(2*k1*L)+k2*L*(y0-y1)

                v=-kp1*(y1-yr)-kp2*(y2-vr)-kp3*(k1*L*L-g-ar)+wr


  dys1=ys2
   dys2=k1*Ls*Ls-g



       dLs=-k2*(y0-ys1)*Ls+u1+  ua/(2*k1*L)



       u11=v11/(2*k1*Ls)+k2*Ls*(y0-ys1)

                v11=-kp1*(ys1-yr)-kp2*(ys2-vr)-kp3*(k1*Ls*Ls-g-ar)+wr



  




  ey=ys1-y1


  hd=2*we  

   hp=we*we

Ai=1/4

   yr=y0*sin(t*Ai)/2
  
   vr=y0*Ai*cos(t*Ai)/2
  
     ar=-y0*Ai^2*sin(t*Ai)/2

      wr=-y0*Ai^3*cos(t*Ai)/2

 

 
  
  

  "  u1=(-fii/L-.5*Wii)/(2*k1)    
 
   
     "et=ys1-y1

    

epp=1/5000 





      


   de1=e2-L4*(e1-et)
   de2=e3-L3*(e1-et)
   de3=e4-L2*(e1-et)+ua  
   de4=-L1*(e1-et)

      
   et=ys1-y1

  

          "dq1=q2-lan0*E11*(abs(q1-et))^(2/3)
 
          "E11=(q1-et)/(abs(q1-et)+epp)

           "dq2=q3-lan1*E11*(abs(q1-et))^(1/2)

     
     dq1=q2
    dq2=q3
       Ri=24+t/2
    Ti=(q1-et)+3*q2/Ri+3*q3/Ri^2

  dq3=(-Ri^3)*Ti


     Si=q3+kdd*q2+kpp*q1


   " ua=(-2.5*sign(Si)-kdd*q3-kpp*q2-si)*Sf
 
  "   ua=(e4-kp1*e1- kp2*e2-kp3*e3)*Sf               

            "dq3=-lan2*E11


           

             dq4=q3-q4/2


   



    Duno=abs(e3)+2*Tuno^(1/2)
    Tuno=(abs(e2)+abs(e1)^(2/3))
    Nuno=e3 +2*(e2+sign(e1)*abs(e1)^(2/3))/sqrt(tuno+epp)


   
   "  ua=-e4-2*(Nuno)/(duno+epp)
   
   
    alpha4=3
    alpha3=2
    alpha2=1.5
   alpha1=1.1
MM=5

  YM=ys1-y1

  Vm=cos(t)

  Am=-sin(t)

 w1 = -alpha4*MM^(1/4)*(abs(v1-yM)^(3/4))*sign(v1-yM) + v2
  dv1=w1
  w2 =-alpha3*MM^(1/3)*(abs(v2-w1)^(2/3))*sign(v2-w1)+v3
  dv2=w2
  w3 = -alpha2*MM^(1/2)*(abs(v3-w2)^(1/2))*sign(v3-w2)+v4
  
   dv3=w3
   w4 = -alpha1*MM*sign(v4-w3)
   dv4=w4


   
  Ta=-k11*abs(e1)^(1/3)*sign(e1)-k22*sqrt(abs(e2))*sign(e2)
  Tb=-k33*abs(e3)*sign(e3)-k44*e3/(abs(e3)+epp)

 ua=-e4+Ta+Tb



   


k11=3
k22=3
k33=2
k44=1.2


   g=6


   END


